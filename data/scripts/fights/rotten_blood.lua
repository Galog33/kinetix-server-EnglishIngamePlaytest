-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The five fights of the Rotten Blood: two pairs of twins, and then Bakragore,
-- who does what all of them do. What they and the players leave on the ground
-- decides the fight. How to get to them is in `quests/rotten_blood.lua`.
--
-- ASSUMED(15.40): what happens, when and how much it hurts is told by the
-- guides of the official game; how often mushrooms, pillars and beams come was
-- chosen by us, and so was what else is marked below.
local bosses = include("bosses")
local bakragore = include("quests/bakragore")
local at = world.position

local LEVEL = 250
local MOST_JAWS, JAW_AGAIN = 5, 10 -- the last in seconds
local JAW = "Elder Bloodjaw"

local function share_of(player, percent)
	return math.floor(player:max_health() * percent / 100)
end

-- Agony: a part of all the life, that nothing protects from.
local function agony(player, percent, effect)
	local amount = share_of(player, percent)
	player:wound({ element = "agony", from = amount, to = amount, effect = effect })
end

--------------------------------------------------- what is left on the ground

-- Each stage of a track lasts so many seconds and then becomes the next. It
-- `hurts` the players there, in percent of their life, and `heals` the boss.
local MOULD = { { kind = 42851, lasts = 12, hurts = 12.5, heals = { 15000, 18000 } } }
local THIN_MOULD = { { kind = 42851, lasts = 12, hurts = 3 } }
-- ASSUMED(15.40): the guides call the agony of the spores minor and that of the
-- others considerable, and tell only how long the second hex lasts.
local SPORES = {
	{ kind = 43294, lasts = 4, hurts = 2, hex = "lesser" },
	{ kind = 43295, lasts = 6, hurts = 8, hex = "greater", bursts = true, heals = { 13500, 13500 } },
	{ kind = 43296, lasts = 6, hurts = 12, hex = "greater", heals = { 27000, 27000 } },
}
local HEX_LASTS = 15
local SPARKS = {
	{ kind = 43589, lasts = 3, hurts = 3, heals = { 200, 200 } },
	{ kind = 43625, lasts = 2, hurts = 3, heals = { 400, 400 } },
}

local function darkfield(heals)
	return { { kind = 43927, lasts = 3, hurts = 3, heals = { heals, heals } } }
end

local function key(place)
	return place.x * 65536 + place.y
end

local function enter_stage(room, track, number)
	local stage = track.stages[number]
	if not stage or not track.item:exists() then
		if track.item:exists() then
			track.item:remove()
		end
		if room.tracks[track.key] == track then
			room.tracks[track.key] = nil
		end
		return
	end
	track.stage = number
	if track.item:type() ~= stage.kind then
		track.item:become(stage.kind)
	end
	room:later(stage.lasts, function()
		if room.tracks[track.key] == track and track.stage == number then
			enter_stage(room, track, number + 1)
		end
	end)
end

local function lay(room, place, stages)
	local number = key(place)
	local old = room.tracks[number]
	if old and old.item:exists() then
		old.item:remove()
	end
	local item = world.create(stages[1].kind, 1, place)
	local track = item and { item = item, stages = stages, key = number, by_boss = stages == MOULD or stages == THIN_MOULD or stages == SPORES }
	room.tracks[number] = track
	if track then
		enter_stage(room, track, 1)
	end
end

local function stage_at(room, place)
	local track = room.tracks[key(place)]
	return track and track.stages[track.stage], track
end

local function touches(room, player)
	local stage, track = stage_at(room, player:position())
	if not stage then
		return
	end
	agony(player, stage.hurts, "agony")
	if stage.hex then
		player:put_hex(stage.hex, HEX_LASTS)
	end
	if stage.bursts then
		enter_stage(room, track, track.stage + 1)
	end
end

local function feeds(room, boss)
	local stage = not room.pure and stage_at(room, boss:position())
	if stage and stage.heals then
		boss:heal(math.random(stage.heals[1], stage.heals[2]))
		world.effect(boss:position(), "red magic")
	end
end

local function sweep(room)
	for _, track in pairs(room.tracks or {}) do
		if track.item:exists() then
			track.item:remove()
		end
	end
	room.tracks = {}
	if room.charge and room.charge:exists() then
		room.charge:remove()
	end
	room.charge = nil
end

------------------------------------------------- the two counters of a player

local ENERGY, STACKS = "rotten_blood.energy", "rotten_blood.stacks"
local MOST_ENERGY, GAINS, BURSTS_FOR = 21, 2, 15 -- the last in percent
local MOST_STACKS = 11

local function set_energy(room, player, count)
	room.energy[player:name()] = count
	player:set_icon(ENERGY, count > 0 and "white cross" or nil, count)
end

local function set_stacks(room, player, count)
	room.stacks[player:name()] = count
	player:set_icon(STACKS, count > 0 and "red ball" or nil, count)
end

local function follow(room, player)
	player:when("steps", function(step)
		if not room.fight or not room.region:contains(step.to) then
			return
		end
		touches(room, player)
		local name = player:name()
		local has = room.energy[name] or 0
		if room.leaves and has > 0 and not room.clean[name] and room.region:contains(step.from) then
			lay(room, step.from, room.leaves)
			set_energy(room, player, has - 1)
		end
	end)
end

local BURDEN_SLOT = 9160

local function forget(player)
	player:when("steps", nil)
	player:set_icon(ENERGY, nil)
	player:set_icon(STACKS, nil)
	player:end_strength(BURDEN_SLOT)
end

--------------------------------------------------------------- the mushrooms

local MUSHROOM_EVERY, RIPENS, NEAR, BURST = 4, 15, 1, 2 -- seconds, seconds, tiles, tiles
local SPORE_BURST = { element = "life drain", from = 2500, to = 3000 }

local function mushrooms(room, most)
	local ripe = {} -- by number of the mushroom, seconds
	room:every(MUSHROOM_EVERY, function()
		local boss = room.fight.boss
		if #room.region:monsters("Mushroom") < most then
			local place = boss:free_place(boss:position(), 3)
			if place and room.region:contains(place) then
				room:bring("Mushroom", place)
			end
		end
	end)
	room:every(1, function()
		local players = room.region:players()
		for _, mushroom in ipairs(room.region:monsters("Mushroom")) do
			local number, here = mushroom:number(), mushroom:position()
			ripe[number] = (ripe[number] or 0) + 1
			local bursts = ripe[number] >= RIPENS
			for _, player in ipairs(players) do
				bursts = bursts or here:distance(player:position()) <= NEAR
			end
			if bursts and ripe[number] > 1 then
				ripe[number] = nil
				mushroom:vanish()
				bosses.strike(bosses.circle(here, BURST), "poison area", SPORE_BURST)
			end
		end
	end)
end

------------------------------------------------- the pillars of dark energy

local PILLAR, PILLAR_EVERY, CHAINS_EVERY = "Pillar of Dark Energy", 8, 2
local CHAIN_JUMP, CHAIN_REACHES = 4, 5
local BEAM_EVERY, BEAM_LENGTH = 7, 8

local function shock(room, player, times)
	local dark = room.dark
	player:wound({ element = dark.element, from = dark.damage * times, to = math.floor(dark.damage * 1.1) * times, effect = dark.effect })
end

local function chain(room, first, players)
	local here, hit = first, {}
	for _ = 1, CHAIN_REACHES do
		hit[here:number()] = true
		set_stacks(room, here, MOST_STACKS)
		shock(room, here, 1)
		local nearest, least
		for _, other in ipairs(players) do
			local far = other:exists() and not hit[other:number()] and here:position():distance(other:position())
			if far and far <= CHAIN_JUMP and (not least or far < least) then
				nearest, least = other, far
			end
		end
		if not nearest then
			return
		end
		here = nearest
	end
end

-- Straight ahead, towards whom the boss attacks. All the stacks of whoever is
-- hit hurt at once.
local function beam(room, boss)
	local target = boss:target()
	local there = target and target:position()
	local here = boss:position()
	if not there or not here:distance(there) or here == there then
		return
	end
	local x, y = there.x - here.x, there.y - here.y
	if math.abs(x) >= math.abs(y) then
		x, y = x > 0 and 1 or -1, 0
	else
		x, y = 0, y > 0 and 1 or -1
	end
	for step = 1, BEAM_LENGTH do
		local place = here:offset(x * step, y * step)
		local tile = world.tile(place)
		if not tile or not tile:is_free() then
			return
		end
		world.effect(place, room.dark.effect)
		for _, creature in ipairs(tile:creatures()) do
			if creature:is_player() then
				shock(room, creature, 1 + (room.stacks[creature:name()] or 0))
				set_stacks(room, creature, 0)
			end
		end
	end
end

local function pillars(room, most)
	room:every(PILLAR_EVERY, function()
		if #room.region:monsters(PILLAR) < most then
			local place = room.region:places(1)[1]
			if place then
				room:bring(PILLAR, place)
			end
		end
	end)
	room:every(CHAINS_EVERY, function()
		local players = room.region:players()
		for _, pillar in ipairs(room.region:monsters(PILLAR)) do
			for _, player in ipairs(players) do
				if player:exists() and pillar:position():distance(player:position()) <= 1 then
					chain(room, player, players)
					break
				end
			end
		end
	end)
	room:every(BEAM_EVERY, function() beam(room, room.fight.boss) end)
end

----------------------------------------------------------- the Elder Bloodjaws

local function bring_jaw(room, name)
	local place = room.region:places(1)[1]
	local jaw = place and room:bring(name, place)
	if not jaw then
		return
	end
	jaw:when("death", function()
		if room.fight and not room.fight.won then
			room:later(JAW_AGAIN, function()
				if room.pure then
					room.jaws_away = room.jaws_away + 1
				else
					bring_jaw(room, JAW)
				end
			end)
		end
	end)
	if name == JAW and room.explodes then
		jaw:when("steps", function(step)
			if room.charge and step.to == room.at then
				room.purify()
			end
		end)
	end
end

------------------------------------------------------------ the rotten charge

local CHARGE, CHARGE_RIPE, CHARGE_EVERY = 44049, 44063, 90
local CHARGE_WARNS, CHARGE_LASTS, PURE_FOR, CLEAN_WITHIN = 10, 15, 15, 3
local FIRST_BLOW, SECOND_BLOW = 6, 12
-- ASSUMED(15.40): "noticeably" is all that is known of how much weaker it gets.
local WEAKER = 1.3
local KNIGHTS = { [4] = true, [8] = true }
local KNIGHT_TAKES = { 5, 10 }

-- given: explodes, others = what each blow takes from who is no knight, comes
-- = what it hurts as it appears, first_warning, quiet, bang; all in percent and
-- seconds.
local function rotten_charges(room, given)
	room.explodes = given.explodes

	local function blow(number)
		local boss = room.fight.boss
		local target = boss:target()
		if target and target:is_player() and room.region:contains(target:position()) then
			local takes = KNIGHTS[target:vocation()] and KNIGHT_TAKES or given.others
			agony(target, takes[number], "critical hit")
		end
		if not given.quiet then
			boss:say(number == 1 and "WILL ... PUNISH ... YOU!" or "RAAAR!")
		end
	end

	function room.purify()
		if room.charge:exists() then
			room.charge:remove()
		end
		room.charge, room.pure, room.jaws_away = nil, true, 0
		world.effect(room.at, "holy area")
		for _, player in ipairs(room.region:players()) do
			if room.at:distance(player:position()) <= CLEAN_WITHIN then
				room.clean[player:name()] = true
				set_energy(room, player, 0)
			end
		end
		-- Those that step there are still to finish their step.
		room:later(0, function()
			for _, jaw in ipairs(room.region:monsters(JAW)) do
				room.jaws_away = room.jaws_away + 1
				world.effect(jaw:position(), "poff")
				jaw:vanish()
			end
		end)
		if not given.quiet then
			room.fight.boss:say("WILL ... PUNISH ... YOU!")
		end
		room:later(FIRST_BLOW, function() blow(1) end)
		room:later(SECOND_BLOW, function() blow(2) end)
		room:later(PURE_FOR, function()
			room.pure, room.clean = false, {}
			for _ = 1, room.jaws_away do
				bring_jaw(room, JAW)
			end
			room.jaws_away = 0
		end)
	end

	room:every(CHARGE_EVERY, function()
		local charge = world.create(CHARGE, 1, room.at)
		room.charge = charge
		if given.comes then
			for _, player in ipairs(room.region:players()) do
				player:wound({ element = "agony", from = given.comes, to = given.comes, effect = "agony" })
			end
		end
		local function if_there(seconds, run)
			room:later(seconds, function()
				if room.charge == charge and charge:exists() then
					run()
				end
			end)
		end
		if_there(given.first_warning, function() room.region:message("The rotten charge is going to explode!") end)
		if_there(CHARGE_WARNS, function()
			charge:become(CHARGE_RIPE)
			room.region:message("THE ROTTEN CHARGE WILL EXPLODE SOON!")
		end)
		if_there(CHARGE_LASTS, function()
			charge:remove()
			room.charge = nil
			if given.bang then
				room.region:message(given.bang)
			end
			for _, player in ipairs(room.region:players()) do
				agony(player, given.explodes, "death area")
			end
			world.effect(room.at, "explosion hit")
		end)
	end)
end

--------------------------------------------------------- what all fights share

-- given.track is what the boss leaves behind and given.leaves what players do.
local function rotten(given)
	local boss_name = given.boss
	local place = bakragore:room_of(boss_name)
	local track, leaves, dark, prepares = given.track, given.leaves, given.dark, given.prepares
	local ended = given.ended
	given.track, given.leaves, given.dark, given.prepares = nil, nil, nil, nil
	given.level = LEVEL

	function given.began(room, fight, team)
		local boss = fight.boss
		sweep(room)
		room.energy, room.stacks, room.clean, room.jaws_away = {}, {}, {}, 0
		room.pure, room.leaves, room.dark, room.explodes = false, leaves, dark, nil
		room.last_team = fight.team
		local level, final = bakragore:of_team(team)
		place.fight = { level = level, final = final }
		local jaws = 2 + (level >= 2 and (final and 3 or 1) or 0)
		local echoes = prepares(room, place.fight, team) or {}
		jaws = math.min(MOST_JAWS, jaws + (boss_name == "Bakragore" and 1 or 0))

		boss:when("hurt", function() return room.pure and WEAKER or nil end)
		boss:when("steps", function(step)
			if not room.fight or fight.won then
				return
			end
			feeds(room, boss)
			if track and room.region:contains(step.from) then
				lay(room, step.from, track)
			end
			room.stands = 0
		end)
		for number = 1, jaws do
			bring_jaw(room, echoes[number] or JAW)
		end
		for _, player in ipairs(team) do
			follow(room, player)
			bakragore:refresh(player)
		end

		room.stands = 0
		room:every(1, function()
			room.stands = room.stands + 1
			if track and room.stands == 2 then
				lay(room, boss:position(), track)
			elseif room.stands > 2 then
				feeds(room, boss)
			end
			for _, player in ipairs(room.region:players()) do
				touches(room, player)
				local name = player:name()
				if leaves and not room.clean[name] then
					local has = math.min(MOST_ENERGY, (room.energy[name] or 0) + GAINS)
					set_energy(room, player, has)
					if has == MOST_ENERGY then
						agony(player, BURSTS_FOR, "purple energy")
					end
				end
				local stacks = room.stacks[name] or 0
				if stacks > 0 then
					set_stacks(room, player, stacks - 1)
					shock(room, player, 1)
				end
			end
		end)
	end

	function given.ended(room, won)
		sweep(room)
		place.fight = nil
		for _, player in ipairs(room.region:players()) do
			forget(player)
			bakragore:refresh(player)
		end
		if ended then
			ended(room, won)
		end
	end

	local room = world.boss_room(given)
	room.region:on_leave(function(creature)
		if creature:is_player() then
			forget(creature)
		end
	end)
	return room
end

------------------------------------------------------- the four of Bakragore

-- A taint for whoever hurt it, does not have the one of this boss and has as few
-- as the team fought with.
local function child(given)
	local name, prepares = given.boss, given.prepares
	given.may = function(player) return bakragore.has_charges(player, name) end
	given.time = 15 * 60
	given.prepares = function(room, fight, team)
		for _, player in ipairs(team) do
			bakragore.spend_charges(player, name)
		end
		prepares(room, fight)
	end
	given.fell = function(room)
		local fighters, level = bakragore:fighters(room), bakragore:room_of(name).fight.level
		-- What it leaves still goes by the taints of before.
		after(0, function()
			for fighter in pairs(fighters) do
				local player = world.player_named(fighter)
				if player and bakragore:level(player) == level and not bakragore:has(player, name) then
					bakragore:give(player, name)
					player:message(("You have gained a taint of Bakragore. You have %d now."):format((bakragore:level(player))))
				end
			end
		end)
	end
	return rotten(given)
end

child({
	boss = "Murcion", at = at(33009, 32362, 15),
	lever = at(32979, 32365, 15),
	places = world.between(at(32978, 32365, 15), at(32974, 32365, 15)),
	arrives = at(33009, 32371, 15),
	area = { 32999, 32359, 33019, 32376, 15 }, exit = at(34093, 31980, 14),
	track = MOULD,
	prepares = function(room) mushrooms(room, 8) end,
})

child({
	boss = "Ichgahal", at = at(33008, 32333, 15),
	lever = at(32979, 32333, 15),
	places = world.between(at(32978, 32333, 15), at(32974, 32333, 15)),
	arrives = at(33004, 32341, 15),
	area = { 32998, 32326, 33018, 32343, 15 }, exit = at(34120, 31980, 14),
	track = SPORES,
	prepares = function(room) mushrooms(room, 8) end,
})

local CHILD_CHARGE = { explodes = 40, others = { 20, 40 }, first_warning = 6 }

child({
	boss = "Chagorz", at = at(33044, 32361, 15),
	lever = at(33079, 32367, 15),
	places = world.between(at(33078, 32367, 15), at(33074, 32367, 15)),
	arrives = at(33044, 32373, 15),
	area = { 33034, 32357, 33052, 32376, 15 }, exit = at(34093, 32007, 14),
	leaves = darkfield(375),
	dark = { element = "fire", damage = 1200, effect = "burning" },
	prepares = function(room)
		pillars(room, 8)
		rotten_charges(room, CHILD_CHARGE)
	end,
})

child({
	boss = "Vemiath", at = at(33044, 32332, 15),
	lever = at(33079, 32333, 15),
	places = world.between(at(33078, 32333, 15), at(33074, 32333, 15)),
	arrives = at(33043, 32341, 15),
	area = { 33035, 32327, 33053, 32345, 15 }, exit = at(34119, 32009, 15),
	leaves = SPARKS,
	dark = { element = "energy", damage = 1200, effect = "energy hit" },
	prepares = function(room)
		pillars(room, 8)
		rotten_charges(room, CHILD_CHARGE)
	end,
})

------------------------------------------------------------------ the burden

-- Before the last fight, whoever took an essence in may give it to a devourer
-- of the room with the lever. It is lost only as the fight begins: whoever
-- leaves the room before that keeps it.
local ESSENCES = "rotten_blood.essences"
local essences = {
	Murcion = { item = 43501, devourer = at(33076, 32389, 15), hungry = 43497, fed = 43498, extractor = at(33074, 32390, 15) },
	Ichgahal = { item = 43502, devourer = at(33085, 32398, 15), hungry = 43983, fed = 43984, extractor = at(33084, 32400, 15) },
	Vemiath = { item = 43503, devourer = at(33076, 32407, 15), hungry = 43985, fed = 43986, extractor = at(33074, 32406, 15) },
	Chagorz = { item = 43504, devourer = at(33067, 32398, 15), hungry = 43987, fed = 43988, extractor = at(33068, 32396, 15) },
}
local stages = { -- in percent, by how many were given
	{ dealt = 10, harm = 25, loot = 5, experience = 15 },
	{ dealt = 20, harm = 50, loot = 15, experience = 45 },
	{ dealt = 30, harm = 75, loot = 35, experience = 105 },
	{ dealt = 40, harm = 100, loot = 75, experience = 225 },
}
local given_by = {} -- by name of the boss, who gave its essence
local antechamber = world.region({ areas = { { 33067, 32389, 33085, 32408, 15 } } })
local places = include("quests/places")

local function take_back(name)
	given_by[name] = nil
	places.change(essences[name].fed, essences[name].hungry, essences[name].devourer)
end

local function has_essence(player, name)
	return (player:data(ESSENCES) or {})[name] == true
end

local function set_essence(player, name, has)
	local all = player:data(ESSENCES) or {}
	all[name] = has or nil
	player:set_data(ESSENCES, next(all) and all or nil)
end

for name, essence in pairs(essences) do
	on.use({
		type = essence.item,
		run = function(use)
			if has_essence(use.player, name) then
				return use.player:message(("You are already imbued with the essence of %s."):format(name))
			end
			if use.item:remove(1) then
				set_essence(use.player, name, true)
				world.effect(use.player:position(), "blood")
				use.player:message(("You are imbued with the essence of %s."):format(name))
			end
		end,
	})
	on.use({
		position = essence.devourer,
		run = function(use)
			local player = use.player
			local ready, reason = bakragore.may_face_the_last(player)
			local _, final = bakragore:level(player)
			if given_by[name] then
				return player:message("The devourer has already been fed.")
			elseif not has_essence(player, name) then
				return player:message(("You are not imbued with the essence of %s."):format(name))
			elseif not ready or not final then
				return player:message(ready and "Only who bears the final taint of Bakragore can feed the devourer." or reason)
			elseif places.change(essence.hungry, essence.fed, essence.devourer) then
				given_by[name] = player:name()
				world.effect(essence.devourer, "blood")
				antechamber:message("The difficulty of the upcoming battle has increased!")
			end
		end,
	})
	on.use({
		position = essence.extractor,
		run = function(use)
			local player = use.player
			if not has_essence(player, name) then
				return player:message(("You are not imbued with the essence of %s."):format(name))
			elseif given_by[name] == player:name() then
				take_back(name)
			end
			if player:hand(essence.item, 1) then
				set_essence(player, name, false)
				world.effect(player:position(), "blood")
			end
		end,
	})
end

-- Whoever is taken from there into the fight has not left: that begins first.
antechamber:on_leave(function(creature)
	local player = creature:is_player() and creature:name()
	if player then
		after(0, function()
			for name, giver in pairs(given_by) do
				if giver == player then
					take_back(name)
				end
			end
		end)
	end
end)

-- What the team gave becomes the burden of this fight, and echoes come.
local function bears(fight, team)
	local echoes = {}
	for _, player in ipairs(team) do
		for name in pairs(essences) do
			if given_by[name] == player:name() then
				if fight.final and has_essence(player, name) then
					set_essence(player, name, false)
					echoes[#echoes + 1] = "Echo Of " .. name
				end
				take_back(name)
			end
		end
	end
	local stage = stages[#echoes]
	if stage then
		fight.burden = { stage = #echoes, harm = stage.harm, loot = stage.loot, experience = stage.experience }
		for _, player in ipairs(team) do
			player:strengthen({ slot = BURDEN_SLOT, times = { dealt = 1 - stage.dealt / 100 } })
		end
	end
	return echoes
end

-------------------------------------------------------------------- Bakragore

rotten({
	boss = "Bakragore", at = at(33044, 32394, 15),
	lever = at(33079, 32398, 15),
	places = world.between(at(33078, 32398, 15), at(33074, 32398, 15)),
	arrives = at(33044, 32407, 15),
	area = { 33034, 32389, 33053, 32410, 15 }, exit = at(34107, 32048, 13),
	wait = 68 * 3600, time = 25 * 60,
	may = bakragore.may_face_the_last,
	track = THIN_MOULD, leaves = darkfield(500),
	dark = { element = "death", damage = 1500, effect = "death area" },
	prepares = function(room, fight, team)
		mushrooms(room, 4)
		pillars(room, 4)
		rotten_charges(room, {
			explodes = 80, others = { 40, 80 }, first_warning = 5, comes = 1250, quiet = true,
			bang = "THE ROTTEN ENERGY EXPLODES!",
		})
		-- It is lost once nobody is left there.
		room:every(3, function()
			if #room.region:players() == 0 then
				room:empty()
			end
		end)
		return bears(fight, team)
	end,
	fell = function(room)
		local fighters, others, any = bakragore:fighters(room), {}, false
		for name in pairs(room.fight.team) do
			if not fighters[name] then
				others[name], any = true, true
			end
		end
		after(0, function()
			bakragore:finish(fighters, { won = true })
			if any then
				bakragore:fail(others)
			end
		end)
	end,
	ended = function(room, won)
		if not won then
			bakragore:fail(room.last_team)
		end
	end,
})
