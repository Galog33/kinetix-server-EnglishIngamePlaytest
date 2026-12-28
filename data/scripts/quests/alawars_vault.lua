-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Alawar's Vault: a lever takes away the magic walls, until the server opens
-- again.
local places = include("quests/places")
local at = world.position

local MAGIC_WALL = 2129

on.use({
	position = at(32180, 31633, 8),
	run = function(use)
		if use.item:type() ~= places.LEVER then
			return false
		end
		for x = 32186, 32189 do
			places.take(MAGIC_WALL, at(x, 31626, 8))
		end
		use.item:remove()
	end,
})
