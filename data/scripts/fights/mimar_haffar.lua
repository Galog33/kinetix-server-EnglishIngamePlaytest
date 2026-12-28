-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Mimar Haffar, of Make Believe, at the difficulty that the leader picks and on
-- two floors. From the wikis: he is locked in the middle of the lower floor and
-- cannot be hurt. Upstairs, Moonstone Miners drop crystals; ten of them, of 10
-- charges each, fill an Energy Cannon. With both at 100 he is loose and can be
-- hurt for 45 seconds, and then everything starts again. Trapped Souls walk
-- about, may become unstable and explode two seconds later for a quarter of the
-- health, and at last go to the boss, who gets a charge from each. Only holy
-- damage hurts them; a knight can challenge them and take them to the essence
-- tanks in the north. Moonsilver Custodians leave their cells over time and go
-- for the teleports in the west and in the east. The portal between the floors
-- can be used once every 30 seconds.
-- Difficulty 10: players may switch places, and some minions are faster. 25:
-- the barriers of the cells break more often and custodians explode as they die.
-- ASSUMED(15.40): no source gives the numbers marked here. No level is asked
-- either, and the room is ours: CipSoft only told how many may go and the times.
local bosses, make_believe = include("bosses"), include("quests/make_believe")

local at = world.position
local STAFF = 4 -- the least rank that no rule holds back
local LOW, UP = at(34400, 32340, 10), at(34450, 32340, 9) -- the middle of each floor
local BOSS_AT = at(34400, 32338, 10)

local CRYSTAL, CHARGES_EACH, FULL = 54267, 10, 100
local HURT_FOR = 45 -- seconds
local CANNONS = {
	{ at = LOW:offset(-7, 6), empty = 53678, charged = 53680 },
	{ at = LOW:offset(7, 6), empty = 53679, charged = 53681 },
}
local PORTAL_WAIT = 30 -- seconds
local PORTALS = {
	{ from = LOW:offset(0, 12), to = UP:offset(0, 9) },
	{ from = UP:offset(0, 11), to = LOW:offset(0, 10) },
}
local MORE_BY_CHARGE = 0.05 -- damage of the boss, for each charge, ASSUMED(15.40)
local SOULS = {
	every = 12, -- seconds, ASSUMED(15.40)
	most = 6, -- ASSUMED(15.40)
	away = 8, -- tiles from the boss where they come, ASSUMED(15.40)
	calm = 3, -- seconds until one may become unstable, ASSUMED(15.40)
	wanders = { 15, 30 }, -- seconds before one goes to the boss, ASSUMED(15.40)
	unstable = 3, -- percent each second, ASSUMED(15.40)
	fuse = 2, -- seconds
	reach = 2, -- "small radius", ASSUMED(15.40)
	part = 0.25,
	steps = 1.5, -- seconds, ASSUMED(15.40)
	follows = 8, -- seconds after who challenged it, ASSUMED(15.40)
	steps_after = 1, -- seconds, ASSUMED(15.40)
}
local TANKS, TANK_REACH = { LOW:offset(-6, -12), LOW:offset(0, -12), LOW:offset(6, -12) }, 2
-- What who took a soul to the tanks gets.
local BLESSING = { times = 10, every = 3, part = 0.05 } -- ASSUMED(15.40)
local MINERS = { amount = 8, back_in = 6 } -- ASSUMED(15.40)
local BARRIER = 14159 -- ASSUMED(15.40): how it looks and where the cells are
local CELLS = {
	{ x = -5, side = -1 }, { x = 5, side = -1 }, { x = -5, side = 1 }, { x = 5, side = 1 },
}
local CUSTODIANS = {
	each = 2, -- in a cell, ASSUMED(15.40)
	first = 20, every = 40, every_at_25 = 25, -- seconds between two cells that open, ASSUMED(15.40)
	closes_after = 15, -- seconds, ASSUMED(15.40)
	most = 12, -- ASSUMED(15.40)
	steps = 1, -- seconds, ASSUMED(15.40)
	explosion = { reach = 1, part = 0.15 }, -- ASSUMED(15.40)
}
local DESCENTS = {
	{ near = UP:offset(-14, 0), to = LOW:offset(-7, 2) },
	{ near = UP:offset(14, 0), to = LOW:offset(7, 2) },
}
local FAST = { chance = 40, pace = 0.6, speed = 1.5 } -- difficulty 10, ASSUMED(15.40)
local SWITCHES = { 20, 35 } -- seconds between two, difficulty 10, ASSUMED(15.40)

local BOSS, CANNON, BLESSED = "mimar-charges", "cannon-charges", "moon-essence" -- icons

local state -- of the fight going on

local function draw_pace()
	return state.level >= 10 and math.random(100) <= FAST.chance and FAST.pace or 1
end

----------------------------------------------------------- cannons and boss

local function place_cannon(index, charged)
	local cannon, spot = state.cannons[index], CANNONS[index]
	if cannon.monster then
		cannon.monster:vanish()
	end
	local monster = state.room:bring(charged and "Charged Cannon" or "Energy Cannon", spot.at)
	cannon.monster = monster
	if monster then
		monster:set_look_item(charged and spot.charged or spot.empty)
		monster:hold(true)
		monster:set_immune(true)
		if charged then
			monster:set_icon(CANNON, "red ball", FULL)
		end
	end
end

local function lock_boss()
	state.boss:teleport(BOSS_AT)
	state.boss:hold(true)
	state.boss:set_immune(true)
	world.effect(BOSS_AT, "teleport")
	state.hurt_until = nil
	for index, cannon in ipairs(state.cannons) do
		cannon.charges = 0
		place_cannon(index, false)
	end
end

local function free_boss()
	state.hurt_until = state.clock + HURT_FOR
	for _, spot in ipairs(CANNONS) do
		world.missile(spot.at, state.boss:position(), "energy ball")
	end
	world.effect(state.boss:position(), "energy area")
	state.boss:set_immune(false)
	state.boss:hold(false)
end

-- Returns whether a crystal did something to this monster.
local function charge(monster)
	for index, cannon in ipairs(state and not state.hurt_until and state.cannons or {}) do
		if cannon.monster and cannon.monster:number() == monster:number() and cannon.charges < FULL then
			cannon.charges = math.min(FULL, cannon.charges + CHARGES_EACH)
			world.effect(monster:position(), "energy hit")
			if cannon.charges < FULL then
				monster:set_icon(CANNON, "red ball", cannon.charges)
				return true
			end
			place_cannon(index, true)
			if state.cannons[1].charges == FULL and state.cannons[2].charges == FULL then
				free_boss()
			end
			return true
		end
	end
	return false
end

on.use({
	type = CRYSTAL,
	run = function(use)
		local target = use.target
		if not target or target:is_item() or not target:is_monster() or not charge(target) then
			return false
		end
		use.item:remove(1)
	end,
})

-- The crystals last a short time, which runs from the death of the miner on and
-- not from when somebody takes them.
on.death({
	monster = "Moonstone Miner",
	run = function(event)
		for _, item in ipairs(event.corpse and event.corpse:contents() or {}) do
			if item:type() == CRYSTAL then
				item:start_fading()
			end
		end
	end,
})

---------------------------------------------------------------- trapped souls

local function bring_soul()
	local place = make_believe.place_near(LOW, 14, 11, function(place)
		return place:distance(BOSS_AT) >= SOULS.away
	end)
	local soul = place and make_believe.bring(state, "Trapped Soul", place)
	if not soul then
		return
	end
	soul:hold(true)
	local info = {
		soul = soul, goes_at = make_believe.due(state, SOULS.wanders), next_step = 0,
		next_check = state.clock + SOULS.calm, pace = draw_pace(),
	}
	state.souls[soul:number()] = info
	-- It follows who challenges it, and attacks nobody for that.
	soul:when("challenged", function(event)
		info.leader, info.follows_until = event.by, state.clock + SOULS.follows
		return false
	end)
end

local function take_soul(info, effect)
	state.souls[info.soul:number()] = nil
	world.effect(info.soul:position(), effect)
	info.soul:vanish()
end

local function bless(player)
	state.blessed[player:number()] = { player = player, left = BLESSING.times, next = state.clock + BLESSING.every }
	player:set_icon(BLESSED, "white cross", BLESSING.times)
end

local function follow(info, place)
	local leader = info.leader
	for _, tank in ipairs(TANKS) do
		if place:distance(tank) <= TANK_REACH then
			-- A familiar does it for who it serves.
			leader = leader:master() or leader
			if leader:is_player() then
				bless(leader)
			end
			return take_soul(info, "holy")
		end
	end
	if state.clock >= info.next_step and place:distance(leader:position()) ~= 1 then
		info.next_step = state.clock + SOULS.steps_after * info.pace
		make_believe.step_to(info.soul, leader:position(), 1)
	end
end

local function think_soul(info)
	local soul, clock = info.soul, state.clock
	local place = soul:position()
	if info.explodes_at then
		if clock >= info.explodes_at then
			make_believe.explode(place, SOULS.reach, SOULS.part)
			take_soul(info, "agony")
		end
		return
	elseif info.leader and clock < info.follows_until and bosses.lives(info.leader) then
		return follow(info, place)
	elseif place:distance(state.boss:position()) <= 1 then
		state.charges = state.charges + 1
		state.boss:set_icon(BOSS, "red ball", state.charges)
		world.missile(place, state.boss:position(), "holy")
		return take_soul(info, "red magic")
	end
	if clock >= info.next_check then
		info.next_check = clock + 1
		if math.random(100) <= SOULS.unstable then
			info.explodes_at = clock + SOULS.fuse
			soul:say("The soul is becoming unstable!")
			return
		end
	end
	if clock >= info.next_step then
		info.next_step = clock + SOULS.steps * info.pace
		if clock >= info.goes_at then
			make_believe.step_to(soul, state.boss:position(), 1)
		else
			make_believe.wander(soul)
		end
	end
end

local function think_souls()
	-- ASSUMED(15.40): no new ones while the boss can be hurt.
	if not state.hurt_until and state.clock >= state.next_soul then
		state.next_soul = state.clock + SOULS.every
		if make_believe.count(state.souls) < SOULS.most then
			bring_soul()
		end
	end
	for number, info in pairs(state.souls) do
		if bosses.lives(info.soul) then
			think_soul(info)
		else
			state.souls[number] = nil
		end
	end
end

-------------------------------------------------------- moonsilver custodians

local function set_barrier(cell, closed)
	for x = -1, 1 do
		local place = UP:offset(cell.x + x, 12 * cell.side)
		local tile = world.tile(place)
		local barrier = tile and tile:item(BARRIER)
		if closed and not barrier then
			world.create(BARRIER, 1, place)
		elseif not closed and barrier then
			barrier:remove()
			world.effect(place, "blocked hit")
		end
	end
end

local function is_empty(cell)
	local corner = UP:offset(cell.x - 1, 12 * cell.side)
	for _, place in ipairs(world.between(corner, corner:offset(2, 2 * cell.side))) do
		local tile = world.tile(place)
		if tile and #tile:creatures() > 0 then
			return false
		end
	end
	return true
end

local function custodian_fell(event)
	if state and state.level >= 25 then
		make_believe.explode(event.creature:position(), CUSTODIANS.explosion.reach, CUSTODIANS.explosion.part)
	end
end

local function fill_cell(index)
	local cell, inside = CELLS[index], {}
	set_barrier(cell, true)
	for number = 1, CUSTODIANS.each do
		local place = UP:offset(cell.x - 1 + (number - 1) * 2, 13 * cell.side)
		local custodian = make_believe.bring(state, "Moonsilver Custodian", place)
		if custodian then
			custodian:hold(true)
			custodian:when("death", custodian_fell)
			local info = { custodian = custodian, next_step = 0, pace = draw_pace() }
			state.custodians[custodian:number()] = info
			inside[#inside + 1] = info
		end
	end
	state.cells[index] = { inside = inside }
end

local function open_a_cell()
	local closed = {}
	for index, cell in ipairs(state.cells) do
		if not cell.closes_at then
			closed[#closed + 1] = index
		end
	end
	local index = make_believe.one_of(closed)
	if index then
		state.cells[index].closes_at = state.clock + CUSTODIANS.closes_after
		set_barrier(CELLS[index], false)
		for _, info in ipairs(state.cells[index].inside) do
			info.loose = true
		end
	end
end

local function think_custodian(info)
	if not info.loose or info.below or state.clock < info.next_step then
		return
	end
	info.next_step = state.clock + CUSTODIANS.steps * info.pace
	local custodian, place = info.custodian, info.custodian:position()
	local one, other = DESCENTS[1], DESCENTS[2]
	local goal = place:distance(one.near) <= place:distance(other.near) and one or other
	if place ~= goal.near then
		-- Players, magic walls or wild growth may close the way: it waits.
		return make_believe.step_to(custodian, goal.near)
	end
	info.below = true
	world.effect(place, "teleport")
	custodian:hold(false)
	custodian:teleport(goal.to)
	world.effect(goal.to, "teleport")
	if info.pace < 1 then
		custodian:set_speed(math.floor(custodian:speed() * FAST.speed))
	end
end

local function think_custodians()
	if state.clock >= state.next_cell then
		state.next_cell = state.clock + (state.level >= 25 and CUSTODIANS.every_at_25 or CUSTODIANS.every)
		open_a_cell()
	end
	for number, info in pairs(state.custodians) do
		if bosses.lives(info.custodian) then
			think_custodian(info)
		else
			state.custodians[number] = nil
		end
	end
	for index, cell in ipairs(state.cells) do
		if cell.closes_at and state.clock >= cell.closes_at and is_empty(CELLS[index])
			and make_believe.count(state.custodians) + CUSTODIANS.each <= CUSTODIANS.most then
			fill_cell(index)
		end
	end
end

-------------------------------------------------------------------- the fight

local function think_blessings()
	for number, blessing in pairs(state.blessed) do
		local player = blessing.player
		if not player:exists() then
			state.blessed[number] = nil
		elseif state.clock >= blessing.next then
			blessing.next, blessing.left = state.clock + BLESSING.every, blessing.left - 1
			player:heal(math.floor(player:max_health() * BLESSING.part))
			world.effect(player:position(), "blue magic")
			if blessing.left > 0 then
				player:set_icon(BLESSED, "white cross", blessing.left)
			else
				player:set_icon(BLESSED)
				state.blessed[number] = nil
			end
		end
	end
end

local function switch_two()
	local players = make_believe.players(state)
	if #players < 2 then
		return
	end
	local one = table.remove(players, math.random(#players))
	local other = make_believe.one_of(players)
	local here, there = one:position(), other:position()
	one:teleport(there)
	other:teleport(here)
	world.effect(here, "teleport")
	world.effect(there, "teleport")
end

local function think()
	if state.hurt_until and state.clock >= state.hurt_until then
		lock_boss()
	end
	think_souls()
	think_custodians()
	make_believe.keep(state, state.miners, {
		name = "Moonstone Miner", amount = MINERS.amount, back_in = MINERS.back_in,
		places = function() return make_believe.place_near(UP, 13, 9) end,
	})
	think_blessings()
	if state.level >= 10 and state.clock >= state.next_switch then
		state.next_switch = make_believe.due(state, SWITCHES)
		switch_two()
	end
end

local function begin()
	for index in ipairs(CELLS) do
		fill_cell(index)
	end
	lock_boss()
	state.next_switch = make_believe.due(state, SWITCHES)
end

local function stop()
	if not state then
		return
	end
	make_believe.dismiss(state)
	for _, cannon in ipairs(state.cannons) do
		if cannon.monster and cannon.monster:exists() then
			cannon.monster:vanish()
		end
	end
	for _, blessing in pairs(state.blessed) do
		if blessing.player:exists() then
			blessing.player:set_icon(BLESSED)
		end
	end
	for _, cell in ipairs(CELLS) do
		set_barrier(cell, false)
	end
	state = nil
end

local room = world.boss_room({
	boss = "Mimar Haffar", at = BOSS_AT,
	lever = at(34331, 32360, 10),
	places = world.between(at(34330, 32360, 10), at(34326, 32360, 10)),
	arrives = at(34400, 32347, 10),
	area = { 34384, 32326, 34466, 32354, 9, 10 }, exit = at(34328, 32363, 10),
	time = 15 * 60, difficulty = true,
	began = function(room)
		state = {
			cannons = { { charges = 0 }, { charges = 0 } }, charges = 0,
			souls = {}, custodians = {}, cells = {}, blessed = {}, used_portal = {},
			miners = { alive = {}, returns = {} },
			next_soul = SOULS.every, next_cell = CUSTODIANS.first,
		}
		make_believe.go_on(room, state, think, begin)
	end,
	fell = stop,
	ended = stop,
})

make_believe.when_hurt(room, function(event)
	if state and state.charges > 0 and event.by and event.by:number() == state.boss:number() then
		return 1 + state.charges * MORE_BY_CHARGE
	end
end)

for _, portal in ipairs(PORTALS) do
	on.step_in({
		position = portal.from,
		run = function(step)
			local player = step.creature
			if not player:is_player() then
				return
			end
			local used, name = state and state.used_portal or {}, player:name()
			local wait = state and used[name] and math.ceil(used[name] + PORTAL_WAIT - state.clock) or 0
			if wait > 0 and player:rank() < STAFF then
				player:teleport(step.from)
				-- ASSUMED(15.40): the words.
				return player:message(("You have to wait %s to use this portal again."):format(world.in_words(wait)))
			end
			used[name] = state and state.clock
			player:teleport(portal.to)
			world.effect(portal.from, "teleport")
			world.effect(portal.to, "teleport")
		end,
	})
end
