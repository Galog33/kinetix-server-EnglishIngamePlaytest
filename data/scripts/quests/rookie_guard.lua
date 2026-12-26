-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Rookie Guard, mission 9: five beams hold up the tunnel of the trolls.
-- The rest of the mission is in the older scripts.
local quests = include("tools/quests")

local HIT = 10
local MISSION, BEAMS = "U9_1.TheRookieGuard.Mission09", "U9_1.TheRookieGuard.TunnelPillars"
-- The mission goes from 2, with every beam whole, to 7.
local STARTED, DONE = 2, 7

for number = 0, 4 do
	local beam = 2 ^ number
	quests.want("pick", {
		unique_id = 40050 + number,
		run = function(use, _, tile)
			local player = use.player
			local mission, weakened = player:quest(MISSION), player:quest(BEAMS)
			if mission < STARTED or mission > DONE then
				return false
			elseif bit.band(weakened, beam) ~= 0 then
				player:message(
					"You've already weakened this beam. Better leave it alone now so it won't collapse "
						.. "before you are out of here."
				)
				return
			end
			player:set_quest(BEAMS, weakened + beam)
			player:set_quest(MISSION, mission + 1)
			player:say("<crack>", tile.position)
			world.effect(tile.position, HIT)
			if mission + 1 == DONE then
				player:message("This was the last beam. Now, get out of here before the cave collapses!")
				player:gain_experience(100)
			else
				player:message("That should weaken the beam enough to make it collapse soon.")
			end
		end,
	})
end
