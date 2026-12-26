-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Ape City, mission 7: three casks of the lizards' temple are broken.
local tools, quests = include("tools/common"), include("tools/quests")

local BLAST, SPARKS = 5, 15
local CASK, REMAINS, BACK_AFTER = 4848, 3134, 3 * 60
local CASKS, ENOUGH = "U7_6.TheApeCity.Casks", 3

quests.want("crowbar", {
	action_id = 40041,
	run = function(use, cask, tile)
		local broken = use.player:quest(CASKS)
		if cask:type() ~= CASK or broken >= ENOUGH then
			return false
		end
		local at = tile.position
		if tools.change_for(BACK_AFTER, cask, REMAINS) then
			use.player:set_quest(CASKS, broken + 1)
			world.effect(at, BLAST)
			after(BACK_AFTER * 1000, function()
				world.effect(at, SPARKS)
			end)
		end
	end,
})
