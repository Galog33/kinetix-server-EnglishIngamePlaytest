-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Deeper Fibula: the draw well that leads below.
on.use({
	position = { world.position(32171, 32439, 7), world.position(32172, 32439, 7) },
	run = function(use)
		use.player:teleport(world.position(32172, 32439, 8))
	end,
})
