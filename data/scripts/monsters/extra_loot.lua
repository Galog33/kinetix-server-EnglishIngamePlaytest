-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What monsters leave besides their own loot. Nothing for now: to add some,
-- take the two dashes off an example and change it. The chance is in percent.
on.startup(function()
	-- One monster:
	-- world.add_loot({ monster = "Dragon", item = "platinum coin", chance = 1 })
	-- All of them:
	-- world.add_loot({ item = "gold coin", chance = 5, count = { 1, 10 } })
end)
