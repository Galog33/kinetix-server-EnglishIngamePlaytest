-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Pits of Inferno: breaking a stone cools the river of lava.
local quests = include("tools/quests")

local SMOKE = 68
local STONE, RUBBLE, LAVA, COOLED = 1791, 3141, 21477, 5815

-- Row, first and last tile of each part that cools.
local river = {
	{ 32333, 32809, 32814 },
	{ 32334, 32807, 32814 },
	{ 32335, 32807, 32814 },
	{ 32336, 32807, 32811 },
	{ 32337, 32805, 32811 },
	{ 32338, 32805, 32811 },
	{ 32339, 32805, 32806 },
	{ 32339, 32809, 32810 },
}

quests.want("pick", {
	position = world.position(32808, 32334, 11),
	run = function(_, _, stone_tile)
		local stone = stone_tile:item(STONE)
		if not stone then
			return false
		end
		for _, part in ipairs(river) do
			for x = part[2], part[3] do
				local tile = world.tile(world.position(x, part[1], 11))
				local lava = tile and tile:item(LAVA)
				if lava then
					lava:become(COOLED)
				end
			end
		end
		stone:become(RUBBLE)
		world.effect(stone_tile.position, SMOKE)
	end,
})
