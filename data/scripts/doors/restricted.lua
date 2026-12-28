-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Doors that let through only who has the level or did the quest. They open
-- for one player, who is taken in, and close behind.
local doorway = include("doorway")
local doors = include("doors")

-- On doors of level, the action id is the level plus this.
local FIRST_LEVEL = 1000

doorway.restrict(doors.level, "Only the worthy may pass.", function(player, mark)
	return mark > 0 and player:level() >= mark - FIRST_LEVEL
end)

doorway.restrict(doors.quest, "The door seems to be sealed against unwanted intruders.", function(player, mark)
	return mark > 0 and player:data("storage." .. mark) ~= nil
end)
