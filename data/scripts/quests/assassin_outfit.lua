-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Assassin Outfits: Erayo lets nobody near whom he can see coming.
on.step_in({
	position = world.position(32517, 32909, 7),
	run = function(step)
		local player = step.creature
		if player:is_player() and not player:has_condition("invisibility") then
			player:teleport(world.position(32519, 32914, 7))
			world.effect(player:position(), "poff")
			player:say("Why are you sneaking around to my house? Think I don't see you?")
		end
	end,
})
