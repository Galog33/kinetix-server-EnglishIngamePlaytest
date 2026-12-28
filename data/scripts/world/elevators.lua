-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Elevators: the dwarven one of Kazordoon, and those with a cabin that goes up
-- and down with whoever stands in it.
local places = include("quests/places")
local at = world.position

--------------------------------------------------------------------- Kazordoon

-- Each lever sends whoever stands to the west of it to the other floor.
local floors = { [at(32637, 31881, 7)] = 2, [at(32637, 31881, 2)] = 7 }

for lever, floor in pairs(floors) do
	on.use({
		position = lever,
		run = function(use)
			local kind = use.item:type()
			if kind ~= places.LEVER and kind ~= places.PULLED then
				return false
			end
			use.item:become(kind == places.LEVER and places.PULLED or places.LEVER)
			local from = lever:offset(-1, 0, 0)
			local to = world.position(from.x, from.y, floor)
			for _, creature in ipairs(world.tile(from):creatures()) do
				if creature:is_player() and creature:teleport(to) then
					world.effect(from, "teleport")
					world.effect(to, "teleport")
				end
			end
		end,
	})
end

------------------------------------------------------------------------ cabins

-- up, down    where the cabin stops
-- winches     { kind, where } of what moves it
-- sign        what is there only while the cabin is
-- rise, sink  what goes with it, or stays, as it moves
-- aside       where those go who stand in its way, on each floor
local function cabin(given)
	local function here(place)
		return places.find(given.sign, place) ~= nil
	end

	local function move(from, to)
		local riders = world.tile(from):creatures()
		for _, creature in ipairs(world.tile(to):creatures()) do
			creature:teleport(given.aside[to.z])
		end
		given.move(from, to)
		for _, creature in ipairs(riders) do
			creature:teleport(to)
		end
	end

	for _, winch in ipairs(given.winches) do
		on.use({
			position = winch[2],
			run = function(use)
				if use.item:type() ~= winch[1] then
					return false
				end
				local stop = winch[2].z == given.up.z and given.up or given.down
				local other = stop == given.up and given.down or given.up
				if not here(stop) then
					if here(other) then
						move(other, stop)
						given.moved(use.player, stop, winch[2])
					end
				elseif use.player:position() ~= stop then
					use.player:message("Step inside the elevator to use it.")
				else
					move(stop, other)
					given.moved(use.player, other, winch[2])
				end
			end,
		})
	end
end

local function carry(kind, from, to)
	local item = places.find(kind, from)
	return item and item:move_to(to)
end

-- The tavern of Venore. While the cabin is up its rope hangs below, and while
-- it is down the shaft shows above.
do
	local UP, DOWN = at(33051, 32099, 6), at(33051, 32099, 7)
	local CABIN, ROPE, SHAFT, ROPE_BELOW = 17938, 17939, 17942, 17943
	cabin({
		up = UP, down = DOWN, sign = CABIN,
		aside = { [6] = at(33051, 32098, 6), [7] = at(33051, 32100, 7) },
		winches = { { 17940, at(33052, 32099, 6) }, { 17944, at(33052, 32099, 7) } },
		move = function(from, to)
			carry(CABIN, from, to)
			if to == UP then
				carry(ROPE_BELOW, from, to)
				places.change(SHAFT, ROPE, UP)
				places.change(ROPE_BELOW, ROPE, UP)
			else
				carry(ROPE, from, to)
				places.change(ROPE, SHAFT, UP)
				places.change(ROPE, ROPE_BELOW, DOWN)
			end
		end,
		moved = function(player, to, winch)
			player:say(to == UP and "Zrrrt!" or "Srrrt!", winch)
		end,
	})
end

-- Rathleton. The wheel is always on the floor without the cabin.
do
	local UP, DOWN = at(33638, 31903, 5), at(33638, 31903, 6)
	local CABIN, FLOOR, WHEEL = 21057, 21061, 21053
	cabin({
		up = UP, down = DOWN, sign = FLOOR,
		aside = { [5] = at(33638, 31904, 5), [6] = at(33638, 31904, 6) },
		winches = { { 21051, at(33639, 31903, 5) }, { 21058, at(33639, 31903, 6) } },
		move = function(from, to)
			carry(FLOOR, from, to)
			carry(CABIN, from, to)
			carry(WHEEL, to, from)
		end,
		moved = function() end,
	})
end
