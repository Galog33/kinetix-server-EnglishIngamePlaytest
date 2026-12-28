-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Phosphorus, of Make Believe, at the difficulty that the leader picks and in
-- three rooms. He is one creature from the start to the end, so that the
-- difficulty, the time and the reward stay with him; while the second room is
-- played he waits in the third one. From the wikis:
-- First room: he cannot be hurt. He goes to the pedestals of a vocation, and a
-- Rival of that vocation comes in the north: it has to die on its own
-- pedestals. Elsewhere, he gets a charge: he hits harder and takes less. The
-- order is always knight, paladin, sorcerer, druid, monk. After five he goes
-- north and can be hurt for 40 seconds; then it starts again, until he flees.
-- The first player to use the teleporter in the east takes everybody along.
-- Second room: Maior Domus in the arena and Mimar Haffar out of it, four
-- Moonsilver Sentinels that always come back and two Storms that cannot be hurt
-- and root who is near; one more for each boss at half health. If Maior Domus
-- leaves the middle, the middle explodes, again and again, and he gets charges.
-- When he dies, Mimar Haffar comes in with five charges and throws an agony
-- spell that also makes the storms it hits explode. Another teleporter appears
-- when both are dead.
-- Third room: Phosphorus ignores challenges and may cause fear. Disruptive
-- Energies explode after 4 seconds, Sanctified Draining Rifts take 40% of the
-- health left, and a curse takes 10% of the health each second for 8 seconds,
-- and at last 25% to 30%, unless its victim reaches the Shimmering Field.
-- Difficulty 10: protectors also come while he can be hurt, an augur waits
-- where each rival has to go, sentinels leave fields that make the storms
-- stronger, and there are draining fields in the last room. 25: his area spells
-- take the whole last room, with more fields.
-- ASSUMED(15.40): no source gives the numbers marked here. No level is asked
-- either, and the rooms are ours: CipSoft only told how many may go and the times.
local bosses, make_believe = include("bosses"), include("quests/make_believe")

local at = world.position
local ROOM1, ROOM2, ROOM3 = at(34400, 32440, 4), at(34440, 32440, 4), at(34480, 32440, 4) -- their middles
local TELEPORTER = 54608

local NORTH, WALL = ROOM1:offset(0, -9), ROOM1:offset(0, -12)
local RIVALS = { -- "at" is the first of the four pedestals
	{ name = "Knight Rival", vocations = { [4] = true, [8] = true }, at = ROOM1:offset(11, 5) },
	{ name = "Paladin Rival", vocations = { [3] = true, [7] = true }, at = ROOM1:offset(0, 10) },
	{ name = "Sorcerer Rival", vocations = { [1] = true, [5] = true }, at = ROOM1:offset(11, -6) },
	{ name = "Druid Rival", vocations = { [2] = true, [6] = true }, at = ROOM1:offset(-12, -6) },
	{ name = "Monk Rival", vocations = { [9] = true, [10] = true }, at = ROOM1:offset(-12, 5) },
}
local FIRST = {
	starts = 8, -- seconds to the first rival, ASSUMED(15.40)
	pause = 4, -- seconds between a rival and the next one, ASSUMED(15.40)
	other_vocation = 1.3, -- damage of a rival to the other vocations, ASSUMED(15.40)
	hurt_for = 40, -- seconds
	warnings = { { left = 20, text = "THE TEST IS NEARLY OVER" }, { left = 5, text = "THE TEST ENDS NOW!" } },
	more_by_charge = 0.1, -- damage, ASSUMED(15.40)
	less_by_charge = 0.1, -- of what hurts him, ASSUMED(15.40)
	most_less = 0.5, -- ASSUMED(15.40)
	protectors = { amount = 4, back_in = 20 }, -- ASSUMED(15.40)
	teleporter = ROOM1:offset(12, 0),
}
local SECOND = {
	arrives = ROOM2:offset(0, 8),
	outside = ROOM2:offset(0, -10),
	teleporter = ROOM2:offset(11, 0),
	sentinels = { amount = 4, back_in = 8 }, -- seconds, ASSUMED(15.40)
	storms = 2,
	domus_charge = 0.02, -- more damage for each, also of the sentinels, ASSUMED(15.40)
	most_charges = 50, -- ASSUMED(15.40)
	storm_charge = 0.05, -- more damage for each storm that came with a boss, ASSUMED(15.40)
	mimar_charges = 5,
	mimar_charge = 0.05, -- more damage for each, ASSUMED(15.40)
}
local STORM = {
	roots_for = 5, -- seconds
	every = 6, -- seconds, ASSUMED(15.40)
	reach = 2, -- ASSUMED(15.40)
	stronger_reach = 3, stronger_for = 15, -- on a field, difficulty 10, ASSUMED(15.40)
	field_stays = 20, -- seconds, ASSUMED(15.40)
	from = 2000, to = 2600, -- as the spell hits it; the least comes from the wiki
}
local CENTER = {
	leash = 3, -- how far from it Maior Domus may be, ASSUMED(15.40)
	fuse = 3, -- seconds
	reach = 3, -- ASSUMED(15.40)
	from = 3000, to = 3800, -- the least comes from the wiki
}
local BOLT = { every = { 7, 11 }, reach = 2, from = 1500, to = 2000 } -- ASSUMED(15.40), but the least damage
local ARRIVES3 = ROOM3:offset(0, 9)
local ENERGIES = { every = 5, stay = 4, reach = 1, from = 1500, to = 2200 } -- ASSUMED(15.40), but how long they stay
local RIFTS = { kind = 54325, every = 6, most = 6, part = 0.4 } -- ASSUMED(15.40), but the part
local CURSE = { every = { 18, 25 }, field = 54478, seconds = 8, part = 0.1, last = { 25, 30 } } -- "every": ASSUMED(15.40)
local FEAR = { every = { 12, 20 }, reach = 6, seconds = 3 } -- ASSUMED(15.40)
local DRAIN = { kind = 54395, amount = 4, amount_at_25 = 8, moves = 12, part = 0.05 } -- difficulty 10, ASSUMED(15.40)
local WHOLE_ROOM = { every = { 12, 18 }, from = 1200, to = 2000 } -- difficulty 25, ASSUMED(15.40)

local CHARGES, STORMS, CURSED = "phosphorus-charges", "storm-charges", "phosphorus-curse" -- icons

local state -- of the fight going on

local function show_charges(monster, charges)
	monster:set_icon(CHARGES, charges > 0 and "arrow up" or nil, charges)
end

--------------------------------------------------------- items on the floor

local function put(kind, place, ends)
	local item = world.create(kind, 1, place)
	if item then
		table.insert(state.items, { kind = kind, item = item, place = place, ends = ends })
	end
end

local function take(index)
	local item = table.remove(state.items, index).item
	if item:exists() then
		item:remove()
	end
end

-- Which of those of the fight is in a place, if any.
local function item_at(kind, place)
	for index, info in ipairs(state.items) do
		if info.kind == kind and info.place == place then
			return index
		end
	end
end

local function take_all(kind)
	for index = #state.items, 1, -1 do
		if not kind or state.items[index].kind == kind then
			take(index)
		end
	end
end

-- A place without anything of the fight.
local function place_in(middle, across, down)
	return make_believe.place_near(middle, across, down, function(place)
		for _, info in ipairs(state.items) do
			if info.place == place then
				return false
			end
		end
		return true
	end)
end

local function put_teleporter(place, leads)
	state.leads = leads
	put(TELEPORTER, place)
	world.effect(place, "teleport")
	make_believe.shout(state, "A TELEPORTER HAS APPEARED!", place)
end

--------------------------------------------------------------- the first room

-- The whole area of 4x3 tiles counts.
local function is_on_pedestals(rival, place)
	local across, down = place.x - rival.at.x, place.y - rival.at.y
	return place.z == rival.at.z and across >= -1 and across <= 2 and down >= -1 and down <= 1
end

local function rival_fell(event)
	if not state or state.stage ~= 1 or not state.rival or event.creature:number() ~= state.rival:number() then
		return
	end
	local place = event.creature:position()
	state.rival, state.next_rival = nil, state.clock + FIRST.pause
	if is_on_pedestals(RIVALS[state.converted + 1], place) then
		state.converted = state.converted + 1
		world.effect(place, "holy area")
		make_believe.shout(state, "YOU CONVERTED THE ENERGY!", place)
		-- ASSUMED(15.40): how the counter of the north wall looks.
		make_believe.shout(state, ("%d / %d"):format(state.converted, #RIVALS), WALL)
	else
		-- ASSUMED(15.40): the same rival comes again after a mistake.
		state.charges = state.charges + 1
		make_believe.shout(state, "YOU FAILED TO CONVERT THE POWER!", place)
		show_charges(state.boss, state.charges)
	end
end

local function call_rival()
	local rival = RIVALS[state.converted + 1]
	state.boss:teleport(rival.at)
	world.effect(rival.at, "teleport")
	state.rival = make_believe.bring(state, rival.name, NORTH)
	if not state.rival then
		return -- the next time tries again
	end
	state.rival:when("death", rival_fell)
	local place = state.level >= 10 and make_believe.place_near(rival.at, 2, 2)
	if place then
		make_believe.bring(state, "Moonsilver Augur", place)
	end
end

local function start_test()
	state.hurt_until, state.warned = state.clock + FIRST.hurt_for, 0
	state.boss:teleport(NORTH)
	state.boss:set_immune(false)
	world.effect(NORTH, "teleport")
	make_believe.shout(state, "THE TEST BEGINS NOW!", NORTH)
end

local function go_on_with_test()
	local warning = FIRST.warnings[state.warned + 1]
	if state.clock >= state.hurt_until then
		state.hurt_until, state.converted = nil, 0
		state.next_rival = state.clock + FIRST.pause
		state.boss:set_immune(true)
		make_believe.shout(state, "IT STARTS AGAIN!", state.boss:position())
	elseif warning and state.clock >= state.hurt_until - warning.left then
		state.warned = state.warned + 1
		make_believe.shout(state, warning.text, state.boss:position())
	end
end

local function think_first()
	make_believe.keep(state, state.protectors, {
		name = "Moonsilver Protector", amount = FIRST.protectors.amount, back_in = FIRST.protectors.back_in,
		places = function() return make_believe.place_near(ROOM1, 9, 7) end,
		paused = state.hurt_until ~= nil and state.level < 10,
	})
	if state.hurt_until then
		return go_on_with_test()
	elseif state.rival and not state.rival:exists() then
		-- It left without dying: the same one comes again.
		state.rival, state.next_rival = nil, state.clock + FIRST.pause
	end
	if state.rival or state.clock < state.next_rival then
		return
	elseif state.converted >= #RIVALS then
		start_test()
	else
		call_rival()
	end
end

local function flee()
	local boss = state.boss
	state.stage, state.hurt_until, state.charges = 0, nil, 0 -- between two rooms
	show_charges(boss, 0)
	boss:set_immune(true)
	make_believe.shout(state, "PHOSPHORUS ESCAPED - CHASE AFTER HIM!", boss:position())
	world.effect(boss:position(), "teleport")
	make_believe.dismiss(state)
	boss:teleport(ROOM3)
	boss:hold(true)
	boss:set_health(boss:max_health())
	put_teleporter(FIRST.teleporter, 2)
end

-- Charges protect him, and the last blow of the first room makes him flee.
local function boss_hurt(event)
	if not state or state.stage ~= 1 or event.damage <= 0 then
		return
	end
	local times = 1 - math.min(FIRST.most_less, state.charges * FIRST.less_by_charge)
	local left = event.creature:health() - 1
	if event.damage * times <= left then
		return times
	elseif not state.flees then
		state.flees = true
		local fight = state
		after(0, function()
			if state == fight then
				flee()
			end
		end)
	end
	return left / event.damage
end

-------------------------------------------------------------- the second room

local function add_storm()
	local place = make_believe.place_near(ROOM2, 9, 7)
	local storm = place and make_believe.bring(state, "Storm", place)
	if storm then
		storm:hold(true)
		storm:set_immune(true)
		table.insert(state.storms, { storm = storm, next_roots = state.clock + STORM.every, stronger_until = 0 })
	end
end

local function think_storms()
	for _, info in ipairs(state.storms) do
		if math.random(2) == 1 then
			make_believe.wander(info.storm)
		end
		local place = info.storm:position()
		local field = item_at(DRAIN.kind, place)
		if field then
			take(field)
			info.stronger_until = state.clock + STORM.stronger_for
			world.effect(place, "purple energy")
		end
		if state.clock >= info.next_roots then
			info.next_roots = state.clock + STORM.every
			local reach = state.clock < info.stronger_until and STORM.stronger_reach or STORM.reach
			bosses.strike(bosses.circle(place, reach), "roots", function(player) player:afflict("roots", STORM.roots_for) end)
		end
	end
	for index = #state.items, 1, -1 do
		local ends = state.items[index].ends
		if ends and state.clock >= ends then
			take(index)
		end
	end
end

local function charge_domus()
	state.domus_charges = math.min(SECOND.most_charges, state.domus_charges + 1)
	show_charges(state.domus, state.domus_charges)
end

local function think_center(domus, mimar)
	local around = bosses.circle(ROOM2, CENTER.reach)
	if state.explodes_at and state.clock >= state.explodes_at then
		state.explodes_at = nil
		make_believe.shout(state, "The clashing auras trigger a devastating explosion!", ROOM2)
		bosses.strike(around, "energy area", {
			element = "energy", from = CENTER.from, to = CENTER.to, effect = "energy hit", by = mimar or domus,
		})
	end
	if not domus or domus:position():distance(ROOM2) <= CENTER.leash then
		return
	elseif state.clock >= state.next_charge then
		state.next_charge = state.clock + 1
		charge_domus()
	end
	-- ASSUMED(15.40): a dead Mimar Haffar does not prepare it any more.
	if not state.explodes_at and mimar then
		state.explodes_at = state.clock + CENTER.fuse
		bosses.strike(around, "purple energy")
		make_believe.shout(state, "The middle of the room is charging up!", ROOM2)
	end
end

local function throw_bolt(domus, mimar, place)
	world.missile(mimar:position(), place, "energy ball")
	local around, reached = bosses.circle(place, BOLT.reach), {}
	for _, tile in ipairs(around) do
		reached[tostring(tile)] = true
	end
	bosses.strike(around, "agony", { element = "agony", from = BOLT.from, to = BOLT.to, effect = "agony", by = mimar })
	for _, info in ipairs(state.storms) do
		local at_storm = info.storm:position()
		if reached[tostring(at_storm)] then
			bosses.strike(bosses.circle(at_storm, STORM.reach), "energy area", {
				element = "energy", from = STORM.from, to = STORM.to, effect = "energy hit", by = mimar,
			})
		end
	end
	if domus and reached[tostring(domus:position())] then
		charge_domus()
	end
end

local function sentinel_fell(event)
	local place = event.creature:position()
	if state and state.stage == 2 and state.level >= 10 and not item_at(DRAIN.kind, place) then
		-- ASSUMED(15.40): how the field looks.
		put(DRAIN.kind, place, state.clock + STORM.field_stays)
	end
end

local function call_storms_of(domus, mimar)
	local before = state.half
	for name, boss in pairs({ domus = domus or nil, mimar = mimar or nil }) do
		if not state.storm_of[name] and boss:health() <= boss:max_health() / 2 then
			state.storm_of[name], state.half = true, state.half + 1
			add_storm()
		end
	end
	for _, boss in pairs(state.half > before and { domus = domus or nil, mimar = mimar or nil } or {}) do
		boss:set_icon(STORMS, "energy", state.half)
	end
end

local function think_second()
	local domus = bosses.lives(state.domus) and state.domus
	local mimar = bosses.lives(state.mimar) and state.mimar
	if not domus and not mimar then
		state.stage = 0
		make_believe.dismiss(state)
		take_all()
		return put_teleporter(SECOND.teleporter, 3)
	end
	make_believe.keep(state, state.sentinels, {
		name = "Moonsilver Sentinel", amount = SECOND.sentinels.amount, back_in = SECOND.sentinels.back_in,
		places = function() return make_believe.place_near(ROOM2, 9, 7) end,
		born = function(sentinel) sentinel:when("death", sentinel_fell) end,
	})
	call_storms_of(domus, mimar)
	think_storms()
	think_center(domus, mimar)
	if not domus and not state.mimar_inside then
		state.mimar_inside = true
		mimar:hold(false)
		mimar:teleport(ROOM2)
		world.effect(ROOM2, "teleport")
		show_charges(mimar, SECOND.mimar_charges)
	end
	if mimar and state.clock >= state.next_bolt then
		state.next_bolt = make_believe.due(state, BOLT.every)
		local target = mimar:target() or make_believe.one_of(make_believe.players(state))
		if target then
			throw_bolt(domus, mimar, target:position())
		end
	end
end

local function start_second()
	state.stage = 2
	state.sentinels = { alive = {}, returns = {} }
	state.storms, state.storm_of, state.half = {}, {}, 0
	state.domus_charges, state.next_charge = 0, 0
	state.next_bolt = make_believe.due(state, BOLT.every)
	state.domus = make_believe.bring(state, "Final|Maior Domus", ROOM2)
	state.mimar = make_believe.bring(state, "Final|Mimar Haffar", SECOND.outside)
	if state.domus then
		-- He keeps his target.
		state.domus:when("challenged", function() return false end)
	end
	if state.mimar then
		state.mimar:hold(true)
	end
	for _ = 1, SECOND.storms do
		add_storm()
	end
end

--------------------------------------------------------------- the third room

local function end_curse()
	local curse = state.curse
	if curse then
		state.curse = nil
		take_all(CURSE.field)
		if curse.player:exists() then
			curse.player:set_icon(CURSED)
		end
	end
end

local function start_curse(player)
	local place = place_in(ROOM3, 10, 9)
	if place then
		state.curse = { player = player, count = 0, next = state.clock }
		put(CURSE.field, place)
		world.effect(player:position(), "death area")
		player:message("You have been cursed.")
	end
end

local function think_curse(players)
	local curse = state.curse
	if not curse then
		local victim = state.clock >= state.next_curse and make_believe.one_of(players)
		if victim then
			state.next_curse = make_believe.due(state, CURSE.every)
			start_curse(victim)
		end
		return
	end
	local there = false
	for _, player in ipairs(players) do
		there = there or player == curse.player
	end
	if not there then
		return end_curse()
	elseif state.clock < curse.next then
		return
	end
	curse.next, curse.count = curse.next + 1, curse.count + 1
	if curse.count > CURSE.seconds then
		end_curse()
		make_believe.agony(curse.player, math.random(CURSE.last[1], CURSE.last[2]) / 100)
	else
		-- ASSUMED(15.40): which picture shows the counter.
		curse.player:set_icon(CURSED, "brown skull", curse.count)
		make_believe.agony(curse.player, CURSE.part)
	end
end

on.step_in({
	type = RIFTS.kind,
	run = function(step)
		local player = step.creature
		local rift = state and state.stage == 3 and player:is_player() and item_at(RIFTS.kind, step.position)
		if rift then
			take(rift)
			player:message("The rift devours your energy.")
			player:wound({ element = "agony", from = math.floor(player:health() * RIFTS.part), effect = "agony" })
		end
	end,
})

on.step_in({
	type = CURSE.field,
	run = function(step)
		if state and state.curse and step.creature == state.curse.player and item_at(CURSE.field, step.position) then
			end_curse()
			world.effect(step.position, "holy area")
			step.creature:message("The curse fades as you enter the field.")
		end
	end,
})

local function think_drain(players)
	if state.clock >= state.next_fields then
		state.next_fields = state.clock + DRAIN.moves
		take_all(DRAIN.kind)
		for _ = 1, state.level >= 25 and DRAIN.amount_at_25 or DRAIN.amount do
			local place = place_in(ROOM3, 11, 10)
			if place then
				put(DRAIN.kind, place)
			end
		end
	end
	if state.clock >= state.next_drain then
		state.next_drain = state.clock + 1
		for _, player in ipairs(players) do
			if item_at(DRAIN.kind, player:position()) then
				make_believe.agony(player, DRAIN.part)
			end
		end
	end
end

local function think_energies()
	if state.clock >= state.next_energy then
		state.next_energy = state.clock + ENERGIES.every
		local place = make_believe.place_near(ROOM3, 10, 9)
		local energy = place and make_believe.bring(state, "Disruptive Energy", place)
		if energy then
			energy:hold(true)
			energy:set_immune(true)
			state.energies[energy] = state.clock + ENERGIES.stay
		end
	end
	for energy, ends in pairs(state.energies) do
		if not energy:exists() then
			state.energies[energy] = nil
		elseif state.clock >= ends then
			local place = energy:position()
			state.energies[energy], state.minions[energy:number()] = nil, nil
			energy:vanish()
			bosses.strike(bosses.circle(place, ENERGIES.reach), "energy area", {
				element = "energy", from = ENERGIES.from, to = ENERGIES.to, effect = "energy hit", by = state.boss,
			})
		end
	end
end

local function think_rifts()
	if state.clock < state.next_rift then
		return
	end
	state.next_rift = state.clock + RIFTS.every
	local rifts = 0
	for _, info in ipairs(state.items) do
		rifts = rifts + (info.kind == RIFTS.kind and 1 or 0)
	end
	local place = rifts < RIFTS.most and place_in(ROOM3, 11, 10)
	if place then
		put(RIFTS.kind, place)
	end
end

local function frighten()
	state.next_fear = make_believe.due(state, FEAR.every)
	local target = state.boss:target()
	if target and target:is_player() and target:position():distance(state.boss:position()) <= FEAR.reach then
		target:afflict("fear", FEAR.seconds)
		world.effect(target:position(), "blue ghost")
	end
end

local function strike_whole_room()
	state.next_whole_room = make_believe.due(state, WHOLE_ROOM.every)
	local element = math.random(2) == 1 and "ice" or "fire"
	bosses.strike(world.between(ROOM3:offset(-13, -12), ROOM3:offset(13, 12)), element .. " area", {
		element = element, from = WHOLE_ROOM.from, to = WHOLE_ROOM.to, by = state.boss,
	})
end

local function think_third()
	think_energies()
	think_rifts()
	think_curse(make_believe.players(state))
	if state.clock >= state.next_fear then
		frighten()
	end
	if state.level >= 10 then
		think_drain(make_believe.players(state))
	end
	if state.level >= 25 and state.clock >= state.next_whole_room then
		strike_whole_room()
	end
end

local function start_third()
	local clock = state.clock
	state.stage, state.energies = 3, {}
	state.next_energy, state.next_rift = clock + ENERGIES.every, clock + RIFTS.every
	state.next_curse, state.next_fear = make_believe.due(state, CURSE.every), make_believe.due(state, FEAR.every)
	state.next_whole_room = make_believe.due(state, WHOLE_ROOM.every)
	state.next_fields, state.next_drain = clock, clock
	state.boss:hold(false)
	state.boss:set_immune(false)
end

-------------------------------------------------------------------- the fight

on.use({
	type = TELEPORTER,
	run = function(use)
		local place = use.item:position()
		if not state or not state.leads or not place or not item_at(TELEPORTER, place) or not bosses.lives(state.boss) then
			return false
		end
		local leads = state.leads
		state.leads = nil
		take_all()
		local arrives = leads == 2 and SECOND.arrives or ARRIVES3
		for _, player in ipairs(make_believe.players(state)) do
			player:teleport(make_believe.place_near(arrives, 2, 1) or arrives)
		end
		world.effect(arrives, "teleport")
		if leads == 2 then
			start_second()
		else
			start_third()
		end
	end,
})

local THINKS = { think_first, think_second, think_third }

local function think()
	local run = THINKS[state.stage]
	if run then
		run()
	end
end

local function stop()
	if state then
		end_curse()
		make_believe.dismiss(state)
		take_all()
		state = nil
	end
end

local room = world.boss_room({
	boss = "Phosphorus", at = ROOM1,
	lever = at(34328, 32417, 4),
	places = world.between(at(34328, 32418, 4), at(34328, 32422, 4)),
	arrives = at(34400, 32447, 4),
	area = { 34386, 32427, 34494, 32453, 4 }, exit = at(34330, 32423, 4),
	wait = 68 * 3600, difficulty = true,
	began = function(room, fight)
		state = {
			stage = 1, items = {}, converted = 0, charges = 0, next_rival = FIRST.starts,
			protectors = { alive = {}, returns = {} },
		}
		fight.boss:set_immune(true)
		fight.boss:when("hurt", boss_hurt)
		fight.boss:when("challenged", function() return not (state and state.stage == 3) end)
		make_believe.go_on(room, state, think)
	end,
	fell = stop,
	ended = stop,
})

-- What the bosses do harder with their charges, and rivals to another vocation.
make_believe.when_hurt(room, function(event)
	-- Agony is a part of the health.
	if not state or not event.by or event.element == "agony" then
		return
	end
	local number = event.by:number()
	if state.stage == 1 then
		if number == state.boss:number() then
			return 1 + state.charges * FIRST.more_by_charge
		elseif state.rival and number == state.rival:number() and not RIVALS[state.converted + 1].vocations[event.creature:vocation()] then
			return FIRST.other_vocation
		end
	elseif state.stage == 2 then
		local storms = 1 + state.half * SECOND.storm_charge
		if state.sentinels.alive[number] then
			return 1 + (bosses.lives(state.domus) and state.domus_charges * SECOND.domus_charge or 0)
		elseif state.domus and number == state.domus:number() then
			return storms + state.domus_charges * SECOND.domus_charge
		elseif state.mimar and number == state.mimar:number() then
			return storms + (state.mimar_inside and SECOND.mimar_charges * SECOND.mimar_charge or 0)
		end
	end
end)
