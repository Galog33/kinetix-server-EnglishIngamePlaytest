-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The spider that Wyda, the witch, makes up when she is bored.
on.death({
	monster = "Giant Spider Wyda",
	run = function(event)
		event.creature:say("It seems this was just an illusion.")
		if event.worst and event.worst:is_player() then
			event.worst:achieve("Someone's Bored")
		end
	end,
})
