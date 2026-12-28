-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Primal Menace, of the Primal Ordeal. The Magma Bubble has a file of its
-- own.
local at = world.position

world.boss_room({
	boss = "The Primal Menace", at = at(33558, 32759, 15),
	lever = at(33547, 32752, 14),
	places = world.between(at(33548, 32752, 14), at(33552, 32752, 14)),
	arrives = at(33565, 32758, 15),
	area = { 33547, 32749, 33570, 32769, 15 }, exit = at(33520, 32871, 15),
	level = 500,
})
