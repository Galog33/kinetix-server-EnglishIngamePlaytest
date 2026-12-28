-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Killing in the Name of...: what counts for the hunting tasks. What each asks
-- for is in `lib/quests/hunting_tasks.lua`.
local hunting, hunts = include("quests/hunting_tasks"), include("quests/hunts")

hunts.each({
	monster = hunting.prey(),
	party = true,
	run = function(player, event)
		hunting.count(player, event.creature:name():lower())
	end,
})
