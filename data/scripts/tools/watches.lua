-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Watches, clocks and the sundial tell the time of the game.
on.use({
	type = { 2445, 2446, 2447, 2448, 2771, 2906, 6091 },
	run = function(use)
		use.player:message(("The time is %d:%02d."):format(world.clock()))
	end,
})
