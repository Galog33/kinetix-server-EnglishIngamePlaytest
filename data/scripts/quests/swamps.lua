-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Swamps that hide something. Once a week for each player.
local quests = include("tools/quests")

local POFF, RINGS = 3, 9
local READY_AT, REST = "quests.swamps.dig_at", 7 * 24 * 60 * 60
-- Dead snake, small diamond and leech, in a hundred.
-- ASSUMED(15.40): how often each comes, from Canary.
local finds = { { 3998, 39 }, { 3028, 40 }, { 17858, 21 } }

quests.want("shovel", {
	type = { 8716, 15047, 16300, 16306, 17950 },
	run = function(use, _, tile)
		local player = use.player
		if (player:data(READY_AT) or 0) > time() then
			world.effect(tile.position, POFF)
			return
		end
		local roll = math.random(100)
		for _, find in ipairs(finds) do
			roll = roll - find[2]
			if roll <= 0 then
				player:set_data(READY_AT, time() + REST)
				player:hand(find[1])
				player:message(("You dug up a %s."):format(kind(find[1], "name")))
				world.effect(tile.position, RINGS)
				return
			end
		end
	end,
})
