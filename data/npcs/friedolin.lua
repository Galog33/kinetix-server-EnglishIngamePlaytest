-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- ASSUMED(15.40): the sources do not show the clothes.
npc("Friedolin", include("events/wizard_fans")({
	color = "orange", name = "Friedolin", element = "fun", outfit = { look = 128, head = 78, body = 77, legs = 96, feet = 115 },
	others = "There are two other fans, a green one in Venore and a violet one in Thais.",
}))
