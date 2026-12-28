-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Urmahlullu the Immaculate, of Kilmaresh.
local at = world.position

world.boss_room({
	boss = "Urmahlullu the Immaculate", at = at(33918, 31641, 8),
	unique_id = 9545, places = world.between(at(33918, 31626, 8), at(33922, 31626, 8)), arrives = at(33918, 31657, 8),
	area = { 33905, 31636, 33932, 31667, 8 }, exit = at(33919, 31603, 8),
	level = 100,
})
