-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Kusuma, the asura of Marapur: who steps on the energy vein faces her alone.
-- ASSUMED(15.40): 20 hours to come again and 20 minutes to win, as in the other
-- rooms, and where one gets out.
local at = world.position

world.boss_room({
	boss = "Kusuma", at = at(33711, 32780, 5),
	alone = at(33711, 32771, 5),
	arrives = at(33712, 32777, 5),
	area = { 33708, 32777, 33716, 32782, 5 }, exit = at(33712, 32773, 5),
})
