-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Demon Helmet Quest: the teleport of the lever, and the walls that stay
-- open while two players stand on their tiles.
local places = include("quests/places")
local at = world.position

local TELEPORT, STONE = 1949, 1842
local portal, stone = at(33316, 31574, 15), at(33314, 31575, 15)

on.use({
	position = at(33330, 31574, 15),
	run = function(use)
		if use.item:type() == places.LEVER then
			local teleport = places.put(TELEPORT, portal)
			if teleport then
				teleport:lead_to(at(33328, 31592, 14))
				world.effect(portal, "teleport")
			end
			places.take(STONE, stone)
			use.item:become(places.PULLED)
		else
			places.clear(stone, at(33315, 31575, 15))
			places.put(STONE, stone)
			if places.take(TELEPORT, portal) then
				world.effect(portal, "poff")
			end
			use.item:become(places.LEVER)
		end
	end,
})

local WALL = 1295
local tiles = { at(33190, 31629, 13), at(33191, 31629, 13) }
local walls = { at(33210, 31630, 13), at(33211, 31630, 13), at(33212, 31630, 13) }

local function is_held(tile)
	for _, creature in ipairs(world.tile(tile):creatures()) do
		if creature:is_player() then
			return true
		end
	end
	return false
end

local function look(step)
	if not step.creature:is_player() then
		return
	end
	local open = is_held(tiles[1]) and is_held(tiles[2])
	for _, wall in ipairs(walls) do
		if open then
			places.take(WALL, wall)
		elseif not places.find(WALL, wall) then
			places.clear(wall, at(33211, 31631, 13))
			places.put(WALL, wall)
		end
	end
end

on.step_in({ position = tiles, run = look })
on.step_out({ position = tiles, run = look })
