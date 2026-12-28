-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Lost Brother: the bones of Tarun's brother.
local QUEST = "U10_80.TheLostBrotherQuest"

on.step_in({
	position = world.position(32959, 32674, 4),
	run = function(step)
		local player = step.creature
		if player:is_player() and player:quest(QUEST) == 1 then
			player:set_quest(QUEST, 2)
			player:message("You stumble over some old bones. Something is carved into the stone wall here: 'Tarun, my brother, you were right. She's evil.'")
			world.effect(step.position, "green magic")
		end
	end,
})
