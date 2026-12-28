-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Arbaziloth, of No Rest for the Wicked.
local at = world.position

world.boss_room({
	boss = "Arbaziloth", at = at(34036, 32330, 14),
	lever = at(34058, 32395, 14),
	places = world.between(at(34058, 32396, 14), at(34058, 32400, 14)),
	arrives = at(34032, 32331, 14),
	area = { 34019, 32320, 34044, 32341, 14 }, exit = at(33877, 32399, 10),
	level = 250,
})
