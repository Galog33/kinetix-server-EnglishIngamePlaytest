-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- A wall of Oskayaat that hides a way: whoever pushes it comes out on the other
-- side.
local WALL = world.position(33038, 32915, 9)

on.use({
	position = WALL,
	run = function(use)
		if use.item:is_movable() then
			return false
		end
		local comes_from_north = use.player:position().y < WALL.y
		use.player:teleport(WALL:offset(0, comes_from_north and 1 or -1, 0))
	end,
})
