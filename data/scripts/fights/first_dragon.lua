-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The First Dragon and its four descendants. Each descendant waits in a lair
-- for one player. For the dragon itself the lever scatters the team over five
-- rooms, and each fallen challenger leaves a flame that leads to its hall:
--
--   1. The Spirit of Fertility walks over a blossom, and a plant grows of it.
--   2. The plant falls and leaves a bowl of flowers.
--   3. A dragon that nothing hurts walks over the bowl and becomes weaker.
--   4. Once all five fell, six essences come that live off one life.
--   5. The First Dragon.
--
-- The map brings the wardens and the spirit, again and again.
-- ASSUMED(15.40): the flames burn until the fight is over, and the dragon
-- leaves its place at three quarters, half and a quarter of its health.
local bosses, places = include("bosses"), include("quests/places")
local at = world.position
local MINUTE, HOUR = 60, 3600
local QUEST = "U11_02.TheFirstDragon."

-------------------------------------------------------------- the descendants

for _, lair in ipairs({
	{
		boss = "Tazhadur", needs = { "DragonCounter", 200 },
		alone = at(33234, 32276, 12), exit = at(33234, 32278, 12), portal = at(32013, 32467, 8),
		arrives = at(32015, 32466, 8), at = at(32018, 32465, 8), area = { 32004, 32459, 32028, 32470, 8 },
	},
	{
		boss = "Kalyassa", needs = { "ChestCounter", 5 },
		alone = at(33160, 31320, 5), exit = at(33162, 31320, 5), portal = at(32076, 32457, 8),
		arrives = at(32078, 32456, 8), at = at(32079, 32459, 8), area = { 32072, 32450, 32090, 32468, 8 },
	},
	{
		boss = "Zorvorax", needs = { "SecretsCounter", 3 },
		alone = at(33003, 31593, 11), exit = at(33002, 31595, 11), portal = at(32006, 32395, 8),
		arrives = at(32008, 32396, 8), at = at(32015, 32396, 8), area = { 32003, 32387, 32024, 32405, 8 },
	},
	{
		boss = "Gelidrazah the Frozen", needs = { "GelidrazahAccess", 1 },
		alone = at(32276, 31367, 4), exit = at(32278, 31367, 4), portal = at(32077, 32404, 8),
		arrives = at(32076, 32402, 8), at = at(32078, 32400, 8), area = { 32066, 32392, 32088, 32409, 8 },
	},
}) do
	local trial, enough = QUEST .. lair.needs[1], lair.needs[2]
	lair.needs = nil
	lair.wait, lair.time, lair.time_after = 20 * HOUR, 10 * MINUTE, 0
	lair.may = function(player)
		return player:quest(QUEST .. "Questline") > 0 and player:quest(trial) >= enough,
			"You don't have permission to use this portal."
	end
	lair.began = function(_, _, team)
		team[1]:message("You have ten minutes to kill and loot this boss. Otherwise you will lose that chance and will be kicked out.")
	end
	world.boss_room(lair)
end

------------------------------------------------------------- the First Dragon

local BOSS, SPIRIT, PLANT = "The First Dragon", "Spirit of Fertility", "Angry Plant"
local STRONG, WEAKENED, ESSENCE = "Unbeatable Dragon", "Somewhat Beatable", "Dragon Essence"
local BLOSSOM, BOWL, FLAME = 3657, 2983, 775
local HELD = 1066 -- whatever has a unique number stays where it is
local BLOOMS_AT, THRONE = at(33608, 31022, 14), at(33617, 31023, 14)
local FROM_THE_FLAMES, WINNERS = at(33621, 31023, 14), at(33617, 31020, 13)
local DRAGONS, ESSENCES = 5, 6
local hall = world.region({ areas = { { 33609, 31015, 33622, 31030, 14 } } })

local function with_dragons()
	local monsters = {
		{ "Fallen Challenger", at = {
			at(33592, 31013, 14), at(33583, 31022, 14), at(33574, 31013, 14), at(33574, 31031, 14),
			at(33592, 31031, 14),
		} },
	}
	for _, place in ipairs(hall:places(DRAGONS)) do
		table.insert(monsters, { STRONG, at = place })
	end
	return monsters
end

-- What the last fight left behind goes, and the blossom is there again.
local function tidy(room)
	for _, left in ipairs(room.left or {}) do
		if left:exists() then
			left:remove()
		end
	end
	room.left, room.weakened, room.bowl = {}, 0, nil
	places.put(BLOSSOM, BLOOMS_AT):set_attribute("unique_id", HELD)
end

local room = world.boss_room({
	boss = BOSS,
	lever = at(33583, 30992, 14),
	places = world.between(at(33582, 30993, 14), at(33584, 30997, 14)),
	scatters = true,
	arrives = {
		at(33592, 31017, 14), at(33574, 31017, 14), at(33592, 31035, 14), at(33574, 31035, 14), at(33583, 31026, 14),
	},
	area = { 33566, 31006, 33626, 31036, 14 }, exit = at(33597, 30994, 14),
	monsters = with_dragons,
	wait = 20 * HOUR, time = 45 * MINUTE,
	began = tidy,
	ended = tidy,
	fell = function(_, players)
		for _, player in ipairs(players) do
			player:teleport(WINNERS)
			world.effect(WINNERS, "teleport")
			if player:quest(QUEST .. "Feathers") < 1 then
				player:set_quest(QUEST .. "Feathers", 1)
			end
		end
	end,
})

-- Runs with those of a name that die in there while the fight goes on.
local function as_one_falls(name, run)
	on.death({
		monster = name,
		run = function(event)
			if room.fight and not room.fight.won and room.region:contains(event.position) then
				run(event)
			end
		end,
	})
end

as_one_falls("Fallen Challenger", function(event)
	table.insert(room.left, event.corpse)
end)

on.step_in({
	type = FLAME,
	run = function(step)
		if step.creature:is_player() and room.fight and room.region:contains(step.position) then
			step.creature:teleport(FROM_THE_FLAMES)
			world.effect(FROM_THE_FLAMES, "teleport")
		end
	end,
})

on.step_in({
	position = BLOOMS_AT,
	run = function(step)
		local spirit = step.creature
		if room.fight and not spirit:is_player() and spirit:name() == SPIRIT and places.take(BLOSSOM, BLOOMS_AT) then
			spirit:vanish()
			local plant = room:bring(PLANT, BLOOMS_AT)
			if plant then
				plant:say("The fertile spirit brings a plant monster to life!")
			end
		end
	end,
})

as_one_falls(PLANT, function(event)
	local bowl = event.corpse
	if bowl then
		bowl:set_attribute("unique_id", HELD)
		room.bowl = event.position
		table.insert(room.left, bowl)
	end
end)

on.step_in({
	type = BOWL,
	run = function(step)
		local dragon = step.creature
		if room.fight and room.bowl == step.position and not dragon:is_player() and dragon:name() == STRONG then
			dragon:vanish()
			local weakened = room:bring(WEAKENED, step.position)
			if weakened then
				weakened:say("An allergic reaction weakens the dragon!")
			end
		end
	end,
})

local function bring_the_first()
	local dragon = room:bring(BOSS, THRONE)
	if not dragon then
		return
	end
	dragon:roar("BEWARE! THE FIRST DRAGON APPROACHES!")
	dragon:when("hurt", bosses.marks({ 75, 50, 25 }, function(who)
		local to = hall:places(1)[1]
		if to then
			world.effect(who:position(), "teleport")
			who:teleport(to)
			world.effect(to, "teleport")
		end
	end))
end

as_one_falls(WEAKENED, function()
	room.weakened = room.weakened + 1
	if room.weakened ~= DRAGONS then
		return
	end
	local essences, fallen = {}, 0
	for _, place in ipairs(hall:places(ESSENCES)) do
		essences[#essences + 1] = room:bring(ESSENCE, place)
		world.effect(place, "teleport")
	end
	bosses.share_life(essences, function()
		fallen = fallen + 1
		if fallen == #essences then
			room:later(1, bring_the_first)
		end
	end)
end)
