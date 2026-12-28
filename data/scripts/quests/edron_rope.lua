-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- A rope in a cave of Edron, for who has no other way out.
local QUIET = 30 -- seconds
local told = "quests.edron_rope.told"

on.step_in({
	position = world.position(33130, 31796, 11),
	run = function(step)
		local player = step.creature
		if player:is_player() and player:wait_left(told) == 0 then
			player:start_wait(told, QUIET)
			player:message("In this cave there is a rope. It once belonged to a wanderer who was stuck. Only take it if you're stuck as well.")
		end
	end,
})
