-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The cells of the Hive: a gooey mass in each, once a week for every player.
-- ASSUMED(15.40): the week, from Canary.
local GOOEY_MASS, WEEK = 14172, 7 * 24 * 60 * 60

-- The marks are on the map, one for each cell.
for number = 1, 16 do
	local wait = "insectoid-cell-" .. number
	on.use({
		unique_id = 40010 + number,
		run = function(use)
			local player = use.player
			if player:wait_left(wait) > 0 then
				player:message("The insectoid cell is empty.")
				return
			end
			local given, reason = player:give(GOOEY_MASS, 1)
			if not given then
				player:refuse(reason)
				return
			end
			player:start_wait(wait, WEEK)
			player:message("You have found a gooey mass.")
		end,
	})
end
