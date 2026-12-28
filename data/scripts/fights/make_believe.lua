-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The bosses of Make Believe, fought at the difficulty that the leader picks.
-- ASSUMED(15.40): no level is asked, and the size of the rooms and the places in
-- them; CipSoft only told the number of players and the times.
local at = world.position
local MINUTE, HOUR = 60, 3600

world.boss_room({
	boss = "Mimar Haffar", at = at(34400, 32338, 10),
	lever = at(34331, 32360, 10),
	places = world.between(at(34330, 32360, 10), at(34326, 32360, 10)),
	arrives = at(34400, 32347, 10),
	area = { 34384, 32326, 34466, 32354, 9, 10 }, exit = at(34328, 32363, 10),
	time = 15 * MINUTE, difficulty = true,
})

world.boss_room({
	boss = "Maior Domus", at = at(34400, 32390, 4),
	lever = at(34328, 32387, 4),
	places = world.between(at(34328, 32388, 4), at(34328, 32392, 4)),
	arrives = at(34400, 32396, 4),
	area = { 34384, 32376, 34416, 32404, 4 }, exit = at(34330, 32393, 4),
	time = 15 * MINUTE, difficulty = true,
})

world.boss_room({
	boss = "Phosphorus", at = at(34400, 32440, 4),
	lever = at(34328, 32417, 4),
	places = world.between(at(34328, 32418, 4), at(34328, 32422, 4)),
	arrives = at(34400, 32447, 4),
	area = { 34386, 32427, 34494, 32453, 4 }, exit = at(34330, 32423, 4),
	wait = 68 * HOUR, difficulty = true,
})
