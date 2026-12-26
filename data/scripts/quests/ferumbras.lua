-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Ferumbras' Ascension: a ring buried in front of a small tombstone.
local quests = include("tools/quests")

local POFF, SIGNET_RING = 3, 22170
local RING = "U10_90.FerumbrasAscension.Ring"

quests.want("shovel", {
	action_id = 53803,
	run = function(use, _, tile)
		if use.player:quest(RING) >= 1 then
			return false
		end
		use.player:hand(SIGNET_RING)
		use.player:set_quest(RING, 1)
		world.effect(tile.position, POFF)
	end,
})
