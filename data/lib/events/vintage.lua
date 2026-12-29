-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Annual Autumn Vintage: what the members of the Combined Magical Winterberry
-- Society need to know. The vat is in scripts/events/annual_autumn_vintage.lua.
local world_quest = include("events/world_quest")
local rules = system("events/parties").annual_autumn_vintage
local at = world.position

return {
	BERRY = 12252, -- a bunch of winterberries
	TO_ENTER = 3,
	CELLAR = at(32588, 31588, 8),
	THAIS = at(32360, 32190, 7),
	VATS = rules.vats,
	quest = world_quest.new("autumn_vintage", { event = "Annual Autumn Vintage", needed = rules.vats, days = rules.days }),
}
