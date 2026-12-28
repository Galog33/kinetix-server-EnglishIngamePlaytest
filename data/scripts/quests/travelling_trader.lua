-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Travelling Trader: the door in the outlaw camp, for who comes to get the
-- deer.
local doorway = include("doorway")

local MISSION = "U8_1.TheTravellingTrader.Mission02"

doorway.restrict({ { 1642, 1643 } }, "The door seems to be sealed against unwanted intruders.", function(player)
	return player:quest(MISSION) == 3
end, 1108)
