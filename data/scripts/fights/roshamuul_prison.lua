-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The prison of Roshamuul. A key opens the cell of one of the three demons for
-- a single player, and the golden one that of Prince Drazzak for five.
local at = world.position
local MINUTE, HOUR = 60, 3600
local OUTSIDE = at(33611, 32377, 11)

for _, demon in ipairs({
	{ name = "Horadron", key = 20271, x = 33603, at = at(33606, 32417, 12), arrives = at(33607, 32421, 12), area = { 33598, 32413, 33615, 32430, 12 } },
	{ name = "Zavarash", key = 20272, x = 33608, at = at(33565, 32418, 12), arrives = at(33567, 32422, 12), area = { 33553, 32413, 33570, 32430, 12 } },
	{ name = "Terofar", key = 20270, x = 33614, at = at(33524, 32418, 12), arrives = at(33526, 32421, 12), area = { 33513, 32413, 33530, 32430, 12 } },
}) do
	world.boss_room({
		boss = demon.name, at = demon.at,
		key = demon.key, lock = at(demon.x, 32395, 11),
		places = { at(demon.x, 32394, 11) }, arrives = demon.arrives,
		area = demon.area, exit = OUTSIDE,
		wait = 0, time = 15 * MINUTE, time_after = 0, -- the key is what it costs
		began = function(_, _, team)
			for _, player in ipairs(team) do
				player:message("You have entered an ancient demon prison cell!")
				player:message("You have fifteen minutes to kill and loot this boss, else you will lose that chance.")
			end
		end,
	})
end

-- ASSUMED(15.40): the ten hours; players only tell that there is a wait.
world.boss_room({
	boss = "Prince Drazzak", at = at(33528, 32333, 12),
	key = 20273, lock = at(33606, 32362, 11),
	places = world.between(at(33607, 32362, 11), at(33611, 32362, 11)),
	arrives = world.between(at(33526, 32341, 12), at(33530, 32341, 12)),
	area = { 33512, 32326, 33533, 32343, 12 }, exit = OUTSIDE,
	least = 5, wait = 10 * HOUR, time = 60 * MINUTE,
})
