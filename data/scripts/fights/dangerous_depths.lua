-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The bosses of the warzones IV, V and VI, of the Dangerous Depths. There is no
-- lever: thirty crystals in the geode of a warzone open a way in for a few
-- seconds, and as many players as want to may take it. The ways to the warzones
-- are in `../quests/dangerous_depths.lua`.
-- ASSUMED(15.40): what happens is as players tell on TibiaWiki; the numbers
-- that nobody tells, such as how often the lava comes, are ours.
local bosses, places = include("bosses"), include("quests/places")

local at = world.position
local MINUTE, HOUR = 60, 3600

local GEODE, CRYSTALS, FILLS = 27510, { 27509, 27713 }, 30
local STALAGMITES, OPEN_FOR = 388, 8

-- One of the three, with its geode. They wait less than other bosses.
local function warzone(given)
	local geode, filled = given.geode, 0
	given.geode = nil
	given.door = { at = geode:offset(1, 0), shut = STALAGMITES, seconds = OPEN_FOR }
	given.wait, given.time, given.stays = 4 * HOUR, 17 * MINUTE, 20 * MINUTE
	local room = bosses.sealed(given)

	function room.fill(player, crystal)
		if room.door_open or room:is_taken() then
			player:message("The crystal geode can't carry any more crystals.")
		elseif crystal:remove(1) then
			filled = filled + 1
			world.effect(geode, "hit area")
			if filled >= FILLS and room:open() then
				filled = 0
				for _, near in ipairs(world.around(geode, 3)) do
					if near:is_player() then
						near:message("This crystal geode is shaking from a battle nearby.")
					end
				end
			end
		end
	end
	room.geode = geode
	return room
end

-- Lava comes to life at these places, now and then.
local LAVA, LAVA_EVERY, MOST_LAVAS = "Aggressive Lava", 25, 6

local function lava_lives(room, spots)
	room:every(LAVA_EVERY, function()
		for _, place in ipairs(spots) do
			if #room.region:monsters(LAVA) < MOST_LAVAS then
				world.effect(place, "teleport")
				room:bring(LAVA, place)
			end
		end
	end)
end

---------------------------------------------------------- The Baron from Below

-- Again and again he goes to the middle to eat. Unless what he eats is killed
-- first, he gets half of his health back.
local BARON, HUNGRY, MEAL = "The Baron from Below", "The Hungry Baron from Below", "Organic Matter"
local EATS_AT, MEAL_AT, HUNGRY_AFTER, EATS_IN = at(33648, 32300, 15), at(33647, 32300, 15), 15, 10
local SPLITS_INTO = { "Aggressive Matter", 4 }

local function gets_hungry(room, baron)
	room:later(HUNGRY_AFTER, function()
		if not bosses.lives(baron) then
			return
		end
		local back = bosses.turn(baron, HUNGRY)
		baron:teleport(EATS_AT)
		baron:say("Gulp!")
		local meal, over = room:bring(MEAL, MEAL_AT), false
		local function ends()
			if not over then
				over = true
				back()
				gets_hungry(room, baron)
			end
		end
		if not meal then
			return ends()
		end
		meal:when("death", function(event)
			for _ = 1, SPLITS_INTO[2] do
				room:bring(SPLITS_INTO[1], event.creature:position())
			end
			ends()
		end)
		room:later(EATS_IN, function()
			if bosses.lives(meal) then
				meal:vanish()
				ends()
				if bosses.lives(baron) then
					baron:say("Gulp!")
					baron:heal(math.floor(baron:max_health() / 2))
				end
			end
		end)
	end)
end

-- One of the holes after the other glows and blows up.
local HOLE, GLOWING_HOLE, HOLE_EVERY, GLOWS, BLAST_REACH = 390, 391, 15, 4, 3
local HOLES = { at(33652, 32307, 15), at(33644, 32307, 15), at(33644, 32299, 15), at(33652, 32299, 15) }
local BLAST = { element = "fire", from = 1500 }

warzone({
	boss = BARON, at = at(33648, 32303, 15),
	geode = at(33459, 32267, 15),
	arrives = at(33650, 32310, 15),
	area = { 33638, 32291, 33660, 32313, 15 }, exit = at(33462, 32267, 15),
	gate = at(33650, 32312, 15), beyond = at(33668, 32301, 15),
	began = function(room, fight)
		gets_hungry(room, fight.boss)
		lava_lives(room, { at(33648, 32295, 15), at(33648, 32313, 15) })
		local next_hole = 0
		room:every(HOLE_EVERY, function()
			next_hole = next_hole % #HOLES + 1
			local hole = HOLES[next_hole]
			places.change(HOLE, GLOWING_HOLE, hole)
			room:later(GLOWS, function()
				if places.change(GLOWING_HOLE, HOLE, hole) then
					bosses.strike(bosses.circle(hole, BLAST_REACH), "fire attack", BLAST)
				end
			end)
		end)
	end,
	ended = function()
		for _, hole in ipairs(HOLES) do
			places.change(GLOWING_HOLE, HOLE, hole)
		end
	end,
})

--------------------------------------------------------- The Count of the Core

-- Fire is good for him: that of the pipes, unless a magic wall is in its way,
-- and that of the slimes that come out of him and blow up as they die.
local COUNT = "The Count of the Core"
local PIPE, GLOWING_PIPE, PIPES_EVERY, PIPES_GLOW, FIRE_REACHES = 27471, 27467, 12, 2, 10
local PIPES = { -- the first of each four, and where they blow
	{ at(33672, 32331, 15), 1 }, { at(33676, 32339, 15), -1 }, { at(33680, 32330, 15), 1 },
	{ at(33684, 32339, 15), -1 }, { at(33688, 32332, 15), 1 },
}
local SLIME, MOST_SLIMES, SLIME_REST, SLIME_BLAST_REACH = "Snail Slime", 3, 4, 2
local SLIME_BLAST = { element = "fire", from = 1000, to = 1700 }
local BEAST, BEASTS = "Ember Beast", { at(33677, 32333, 15), at(33677, 32337, 15), at(33685, 32333, 15), at(33685, 32337, 15) }

local function pipes_of(set)
	return world.between(set[1], set[1]:offset(3, 0))
end

local function blow(room, set)
	local count, healed = room.fight.boss, false
	for _, pipe in ipairs(pipes_of(set)) do
		places.change(GLOWING_PIPE, PIPE, pipe)
		for step = 1, FIRE_REACHES do
			local place = pipe:offset(0, set[2] * step)
			local tile = world.tile(place)
			if not tile or not tile:is_free() then
				break
			end
			bosses.strike({ place }, "fire attack", BLAST)
			if not healed and bosses.lives(count) and count:position() == place then
				healed = true
				count:heal(math.random(3000, 5000))
			end
		end
	end
end

warzone({
	boss = COUNT, at = at(33681, 32334, 15),
	geode = at(33323, 32109, 15),
	arrives = at(33681, 32338, 15),
	area = { 33668, 32326, 33695, 32343, 15 }, exit = at(33323, 32111, 15),
	gate = at(33681, 32340, 15), beyond = at(33682, 32315, 15),
	monsters = { { BEAST, at = BEASTS } },
	began = function(room, fight)
		local count, rests = fight.boss, false
		count:when("hurt", function()
			if rests or #room.region:monsters(SLIME) >= MOST_SLIMES then
				return
			end
			rests = true
			room:later(SLIME_REST, function() rests = false end)
			after(0, function()
				if room.fight ~= fight or not bosses.lives(count) then
					return
				end
				local slime = room:bring(SLIME, count:position())
				if slime then
					slime:when("death", function(event)
						local place = event.creature:position()
						bosses.strike(bosses.circle(place, SLIME_BLAST_REACH), "explosion", SLIME_BLAST)
						if bosses.lives(count) and count:position():distance(place) <= SLIME_BLAST_REACH then
							count:heal(math.random(2000))
						end
					end)
				end
			end)
		end)
		for _, beast in ipairs(room.region:monsters(BEAST)) do
			beast:when("death", function()
				if bosses.lives(count) then
					count:say("The count absorbs the power of the beast and becomes stronger.")
					count:heal(math.random(15000))
				end
			end)
		end
		room:every(PIPES_EVERY, function()
			local set = PIPES[math.random(#PIPES)]
			for _, pipe in ipairs(pipes_of(set)) do
				places.change(PIPE, GLOWING_PIPE, pipe)
			end
			room:later(PIPES_GLOW, function() blow(room, set) end)
		end)
	end,
	ended = function()
		for _, set in ipairs(PIPES) do
			for _, pipe in ipairs(pipes_of(set)) do
				places.change(GLOWING_PIPE, PIPE, pipe)
			end
		end
	end,
})

-------------------------------------------------------- The Duke of the Depths

-- Five hearts make him stronger and keep him from harm while they beat. Those
-- that are not killed in time walk away as fiery blood.
local DUKE, EMPOWERED, HEART, BLOOD = "The Duke of the Depths", "The Fire Empowered Duke", "Fiery Heart", "Fiery Blood"
local FIRST_HEARTS, HEARTS_EVERY, BEATS = 30, 40, 20
local HEARTS = { at(33712, 32299, 15), at(33715, 32301, 15), at(33714, 32305, 15), at(33710, 32305, 15), at(33709, 32301, 15) }

local function hearts_beat(room, duke)
	if not bosses.lives(duke) then
		return
	end
	room:later(HEARTS_EVERY, function() hearts_beat(room, duke) end)
	local back, beating = bosses.turn(duke, EMPOWERED), 0
	for _, place in ipairs(HEARTS) do
		local heart = room:bring(HEART, place)
		if heart then
			local beats = true
			beating = beating + 1
			local function stops()
				if beats then
					beats, beating = false, beating - 1
					if beating == 0 then
						back()
					end
				end
			end
			heart:when("death", stops)
			room:later(BEATS, function()
				if beats and bosses.lives(heart) then
					heart:become(BLOOD)
					stops()
				end
			end)
		end
	end
	if beating == 0 then
		back()
	end
end

warzone({
	boss = DUKE, at = at(33712, 32303, 15),
	geode = at(33274, 32316, 15),
	arrives = at(33717, 32302, 15),
	area = { 33698, 32293, 33724, 32314, 15 }, exit = at(33275, 32318, 15),
	gate = at(33719, 32302, 15), beyond = at(33691, 32301, 15),
	began = function(room, fight)
		room:later(FIRST_HEARTS, function() hearts_beat(room, fight.boss) end)
		lava_lives(room, { at(33712, 32296, 15), at(33712, 32310, 15) })
	end,
})

-------------------------------------------------------------------- the geodes

on.use({
	type = CRYSTALS,
	run = function(use)
		local geode = use.target
		if not geode or not geode:is_item() or geode:type() ~= GEODE then
			return false
		end
		for _, name in ipairs({ BARON, COUNT, DUKE }) do
			local room = world.boss_room_of(name)
			if room.geode == geode:position() then
				return room.fill(use.player, use.item)
			end
		end
		return false
	end,
})
