-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The orc cave of Edron: a lever takes a stone out of the way.
local places = include("quests/places")
local at = world.position

places.gate({
	lever = at(33172, 31896, 8), kind = 1772, at = at(33171, 31897, 8), aside = at(33171, 31898, 8),
})
