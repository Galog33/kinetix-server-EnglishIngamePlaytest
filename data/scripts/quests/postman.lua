-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Postman Missions, 2: the jammed mailbox on Folda.
local quests = include("tools/quests")

local BLUE = 13
local MISSION = "U7_24.ThePostmanMissions.Mission02"

quests.want("crowbar", {
	position = world.position(32013, 31562, 4),
	run = function(use, _, tile)
		if use.player:quest(MISSION) ~= 1 then
			return false
		end
		use.player:set_quest(MISSION, 2)
		world.effect(tile.position, BLUE)
	end,
})
