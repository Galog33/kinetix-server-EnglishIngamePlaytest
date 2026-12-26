-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Grimvale: liquid silver for traps.
local tools, quests = include("tools/common"), include("tools/quests")

local VEIN, SPENT_VEIN, SPENT_FOR = 22075, 4464, 10 * 60
local LIQUID_SILVER = 22058
-- ASSUMED(15.40): the chance and the rest, both from Canary.
local FINDS, REST = 40, 2 * 60
local READY_AT = "quests.grimvale.silver_at"

quests.want("pick", {
	type = VEIN,
	run = function(use, vein)
		local player = use.player
		if (player:data(READY_AT) or 0) > time() then
			player:message(
				"You are still exhausted from earlier attempts. Getting liquid silver out of the mountain "
					.. "needs concentration and a steady hand."
			)
			return
		end
		player:set_data(READY_AT, time() + REST)
		if math.random(100) > FINDS then
			player:message(
				"Even after a thorough and frustrating search you could not find enough liquified silver "
					.. "in this vein to fill a flask."
			)
			return
		end
		player:hand(LIQUID_SILVER)
		tools.change_for(SPENT_FOR, vein, SPENT_VEIN)
		player:message(
			"Carefully you gather some of the liquified silver from this vein in a small flask. "
				.. "You now feel strangely affected to the moon."
		)
	end,
})
