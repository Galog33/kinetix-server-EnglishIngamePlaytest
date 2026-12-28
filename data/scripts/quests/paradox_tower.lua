-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Paradox Tower: a riddle on each floor.
local places, passages = include("quests/places"), include("quests/passages")
local at = world.position

local LADDER = 1948

-- Levers that bring a ladder once the riddle of the floor is solved, and take
-- it away again. `wants` has a type and a place; `takes` tells that they are
-- used up.
local function riddle(given)
	on.use({
		position = given.lever,
		run = function(use)
			if use.item:type() == places.PULLED then
				places.take(LADDER, given.ladder)
				use.item:become(places.LEVER)
				return
			end
			for _, wanted in ipairs(given.wants) do
				if not places.find(wanted[1], wanted[2]) then
					world.effect(use.item:position(), "poff")
					return
				end
			end
			if given.takes then
				for _, wanted in ipairs(given.wants) do
					places.take(wanted[1], wanted[2])
				end
			end
			places.put(LADDER, given.ladder)
			use.item:become(places.PULLED)
		end,
	})
end

----------------------------------------------------------------- the entrance

-- Four skulls on the pedestals of the hill open the way to the garden.
local SKULL, POISON, pedestals = 3114, 105, {
	at(32563, 31957, 1), at(32565, 31957, 1), at(32567, 31957, 1), at(32569, 31957, 1),
}

on.step_in({
	position = at(32566, 31957, 1),
	run = function(step)
		if not step.creature:is_player() then
			return
		end
		for _, pedestal in ipairs(pedestals) do
			if not places.find(SKULL, pedestal) then
				return
			end
		end
		for _, pedestal in ipairs(pedestals) do
			places.take(SKULL, pedestal)
			world.create(POISON, 1, pedestal)
		end
		step.creature:teleport(at(32479, 31923, 7))
	end,
})

-- Strange carvings that lead out of the garden and out of the tower.
passages.open({
	position = { at(32486, 31927, 7), at(32487, 31927, 7), at(32486, 31928, 7), at(32487, 31928, 7) },
	to = at(32566, 31959, 1),
})

passages.open({
	position = { at(32477, 31905, 7), at(32476, 31906, 7) },
	to = at(32478, 31908, 7),
})

-- A tree that holds its trap back while something lies on its other side.
local GAS, HURTS, weight = 2121, 200, at(32502, 31890, 7)
local cloud = {
	at(32497, 31889, 7), at(32499, 31890, 7), at(32497, 31890, 7), at(32498, 31890, 7),
	at(32496, 31890, 7), at(32494, 31888, 7), weight,
}

local function is_held_back()
	local tile = world.tile(weight)
	if #tile:creatures() > 0 then
		return true
	end
	for _, item in ipairs(tile:items()) do
		if kind(item:type(), "movable") then
			return true
		end
	end
	return false
end

on.step_in({
	position = at(32497, 31888, 7),
	run = function(step)
		if not step.creature:is_player() or is_held_back() then
			return
		end
		for _, place in ipairs(cloud) do
			places.put(GAS, place)
		end
		step.creature:hurt(HURTS)
	end,
})

------------------------------------------------------------------ first floor

-- The stairs show up only while the grass of the garden is grown.
local GRASS, STONE, STAIRS, stairs = 3696, 1791, 1947, at(32478, 31902, 7)

local function change_stairs(from, into)
	if places.change(from, into, stairs) then
		world.effect(stairs, "poff")
	end
end

-- By its number: the level that the tile asks for is not meant for players.
on.step_in({
	unique_id = 25013,
	run = function(step)
		if not step.creature:is_player() then
			return
		end
		for x = 32478, 32479 do
			for y = 31920, 31922 do
				if not places.find(GRASS, at(x, y, 7)) then
					return
				end
			end
		end
		change_stairs(STONE, STAIRS)
	end,
})

on.step_in({
	position = { at(32478, 31908, 7), at(32479, 31908, 7) },
	run = function(step)
		if step.creature:is_player() then
			change_stairs(STAIRS, STONE)
		end
	end,
})

----------------------------------------------- second, fourth and fifth floor

riddle({
	lever = at(32479, 31905, 6),
	ladder = at(32476, 31904, 6),
	wants = {
		{ places.PULLED, at(32476, 31900, 6) },
		{ places.PULLED, at(32477, 31900, 6) },
		{ places.LEVER, at(32478, 31900, 6) },
		{ places.LEVER, at(32479, 31900, 6) },
		{ places.PULLED, at(32480, 31900, 6) },
		{ places.LEVER, at(32481, 31900, 6) },
	},
})

riddle({
	lever = at(32479, 31905, 4),
	ladder = at(32476, 31904, 4),
	takes = true,
	wants = {
		{ 3593, at(32476, 31900, 4) },
		{ 3587, at(32477, 31900, 4) },
		{ 3590, at(32478, 31900, 4) },
		{ 3585, at(32479, 31900, 4) },
		{ 3592, at(32480, 31900, 4) },
		{ 3589, at(32481, 31900, 4) },
	},
})

riddle({
	lever = at(32478, 31904, 3),
	ladder = at(32479, 31904, 3),
	takes = true,
	wants = { { 3537, at(32478, 31903, 3) }, { 3543, at(32479, 31903, 3) } },
})

------------------------------------------------------------------ third floor

-- A ghoul behind a wall, to be lured onto the tile that holds the ladder.
local READY, SPENT, COMES_AFTER, STAYS_FOR = 9125, 9126, 2, 100
local PLATE, PRESSED, plate, ladder = 431, 430, at(32476, 31900, 5), at(32478, 31904, 5)
local cell = world.region({ areas = { { 32476, 31900, 32481, 31901, 5 } } })

on.step_in({
	position = plate,
	run = function(step)
		if not step.creature:is_player() then
			places.change(PLATE, PRESSED, plate)
			places.put(LADDER, ladder)
			step.creature:say("<click>")
		end
	end,
})

local function release()
	places.change(PRESSED, PLATE, plate)
	places.take(LADDER, ladder)
end

on.step_out({
	position = plate,
	run = function(step)
		if not step.creature:is_player() then
			release()
			step.creature:say("<click>")
		end
	end,
})

on.use({
	position = at(32481, 31904, 5),
	run = function(use)
		local lever = use.item
		if lever:type() ~= READY then
			use.player:refuse("You cannot use this object.")
			return
		end
		lever:become(SPENT)
		after(COMES_AFTER * 1000, function()
			world.monster("Ghoul", at(32479, 31900, 5))
		end)
		after(STAYS_FOR * 1000, function()
			cell:remove_monsters()
			release()
			places.change(SPENT, READY, at(32481, 31904, 5))
		end)
	end,
})

-------------------------------------------------------------------- last floor

-- One of the four chests may be opened. Walking up to it burns it for who
-- comes back for another one.
local REWARD = "U7_24.TheParadoxTower.Reward."

for mark, chest in pairs({
	[50308] = { at(32477, 31900, 1), "Egg" },
	[50309] = { at(32478, 31900, 1), "Gold" },
	[50310] = { at(32479, 31900, 1), "Talon" },
	[50311] = { at(32480, 31900, 1), "Wand" },
}) do
	on.step_in({
		action_id = mark,
		run = function(step)
			local player = step.creature
			if player:is_player() and player:quest(REWARD .. chest[2]) ~= 1 then
				world.effect(chest[1], "fire area")
				player:set_quest(REWARD .. chest[2], 1)
			end
		end,
	})
end
