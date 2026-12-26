-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Beginning: the first hole and the first rope of who is new.
local tools, quests = include("tools/common"), include("tools/quests")

local ARROW, SQUARE = 56, 57
local HINTS, HOLE, OPEN_FOR = "U8_2.TheBeginningQuest.TutorialHintsStorage", 594, 30

quests.want("shovel", {
	type = 7749,
	run = function(use, pile, tile)
		if not tools.change_for(OPEN_FOR, pile, HOLE) then
			return false
		elseif use.player:quest(HINTS) < 20 then
			use.player:set_quest(HINTS, 19)
			use.player:message(
				"You dug a hole! Walk onto it as long as it is open to jump down into the forest cave."
			)
			world.effect(tile.position, ARROW)
			world.effect(tile.position, SQUARE)
		end
	end,
})

quests.want("rope", {
	type = 7762,
	run = function(use)
		if use.player:quest(HINTS) < 22 then
			use.player:message(
				"You have successfully used your rope to climb out of the hole. Congratulations! "
					.. "Now continue to the east."
			)
		end
		return false -- the rope still has to climb
	end,
})
