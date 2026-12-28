-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What monsters leave besides their own loot. The chance is in percent.
on.startup(function()
	-- All of them.
	world.add_loot({ item = "christmas token", chance = 100, count = { 1, 10 } })
	-- One of them.
	world.add_loot({ monster = "Dragon", item = "platinum coin", chance = 1 })
end)
