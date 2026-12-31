-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Swamps that hide something. Once a week for each player.
local quests, items = include("tools/quests"), include("items")

local POFF, RINGS = 3, 9
local READY_AT, REST = "quests.swamps.dig_at", 7 * 24 * 60 * 60
-- Dead snake, small diamond and leech.
-- ASSUMED(15.40): how often each comes is what players counted in 67 swamps
-- (TibiaWiki); CipSoft never told it.
local finds = { { 3998, chance = 37 }, { 3028, chance = 22 }, { 17858, chance = 12 } }

quests.want("shovel", {
	type = { 8716, 15047, 16300, 16306, 17950 },
	run = function(use, _, tile)
		local player = use.player
		if (player:data(READY_AT) or 0) > time() then
			world.effect(tile.position, POFF)
			return
		end
		local found = items.draw(finds)[1]
		player:set_data(READY_AT, time() + REST)
		player:hand(found)
		player:message(("You dug up a %s."):format(kind(found, "name")))
		world.effect(tile.position, RINGS)
	end,
})
