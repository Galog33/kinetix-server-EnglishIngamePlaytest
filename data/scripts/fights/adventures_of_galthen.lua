-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The bosses of the Adventures of Galthen.
local at = world.position

world.boss_room({
	boss = "Ahau", at = at(34008, 31696, 10),
	lever = at(34038, 31714, 10),
	places = world.between(at(34037, 31714, 10), at(34033, 31714, 10)),
	arrives = at(34008, 31703, 10),
	area = { 33999, 31692, 34018, 31705, 10 }, exit = at(34036, 31717, 10),
	portal = at(34002, 31706, 10),
})

world.boss_room({
	boss = "Megasylvan Yselda", at = at(32619, 32493, 12),
	lever = at(32578, 32499, 12),
	places = world.between(at(32578, 32500, 12), at(32578, 32504, 12)),
	arrives = at(32619, 32498, 12),
	area = { 32601, 32486, 32633, 32509, 12 }, exit = at(32580, 32480, 12),
	level = 250,
})

world.boss_room({
	boss = "Mitmah Vanguard", at = at(34067, 31409, 11),
	lever = at(34047, 31431, 11),
	places = world.between(at(34048, 31431, 11), at(34052, 31431, 11)),
	arrives = at(34067, 31415, 11),
	area = { 34054, 31400, 34081, 31419, 11 }, exit = at(34060, 31432, 11),
})
