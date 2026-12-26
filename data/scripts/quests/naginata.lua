-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Naginata: a rock over a hole. It hurts who breaks it.
local quests = include("tools/quests")

local POFF, HITS = 3, 6
local hits = 0

quests.want("pick", {
	action_id = 40031,
	run = function(use, rock, tile)
		hits = hits + 1
		if hits >= HITS then
			rock:remove()
			hits = 0
		end
		world.effect(tile.position, POFF)
		use.player:hurt(math.random(31, 39))
	end,
})
