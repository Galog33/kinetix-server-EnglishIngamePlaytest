-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- ASSUMED(15.40): the sources do not show the clothes.
npc("Nathaniel", include("events/wizard_fans")({
	color = "green", name = "Nathaniel", element = "nature", outfit = { look = 128, head = 97, body = 101, legs = 120, feet = 120 },
	others = "There are two other fans, an orange one in Carlin and a violet one in Thais.",
}))
