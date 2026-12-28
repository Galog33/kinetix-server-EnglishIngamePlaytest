-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Brainstealer, of Too Hot to Handle.
local at = world.position

world.boss_room({
	boss = "The Brainstealer", at = at(32499, 31124, 15),
	lever = at(32529, 31122, 15),
	places = world.between(at(32530, 31122, 15), at(32534, 31122, 15)),
	arrives = at(32495, 31129, 15),
	area = { 32490, 31117, 32506, 31132, 15 }, exit = at(32536, 31122, 15),
	level = 250,
})
