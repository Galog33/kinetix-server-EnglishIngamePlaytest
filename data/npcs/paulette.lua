-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- ASSUMED(15.40): the sources do not show the clothes.
npc("Paulette", include("events/wizard_fans")({
	color = "violet", name = "Paulette", element = "power", outfit = { look = 136, head = 132, body = 128, legs = 109, feet = 109 },
	others = "There are two other fans, a green one in Venore and an orange one in Carlin.",
}))
