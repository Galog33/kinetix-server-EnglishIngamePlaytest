-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Dream Courts, The Seven Keys: the lock of an old door that is now part
-- of a table.
local quests = include("tools/quests")

local OLD_LOCK, NAIL = 29992, 953
local LOCK = "U12_00.TheDreamCourts.TheSevenKeys.Lock"

quests.want({ "pick", "kitchen_knife" }, {
	position = {
		world.position(32005, 32002, 14),
		world.position(32005, 32003, 14),
		world.position(32006, 32002, 14),
		world.position(32006, 32003, 14),
	},
	run = function(use)
		local player = use.player
		if player:quest(LOCK) >= 1 then
			player:message("You already removed the old lock.")
			return
		end
		player:hand(OLD_LOCK)
		player:hand(NAIL, 4)
		player:set_quest(LOCK, 1)
		player:message(
			"This table is made of several old doors. One of them has a noticeable ornate lock. "
				.. "Perhaps you could lever it out with a tool."
		)
	end,
})
