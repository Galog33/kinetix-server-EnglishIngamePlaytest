-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What changes in the world is cried by data/scripts/world/world_board.lua.
local says = {
	"Hear me! Hear me! The mage Wyrdin in the Edron academy is looking for brave adventurers to undertake a task!",
	"Hear me! Hear me! The postmaster's guild has open spots for aspiring postmen! Contact Kevin Postner at the post office in the plains south of Kazordoon!",
	"Hear me! Hear me! The inquisition is looking for daring people to fight evil! Apply at the inquisition headquarters next to the Thaian jail!",
}

npc("Towncryer", {
	outfit = { look = 131, head = 95, body = 86, legs = 10, feet = 114, addons = 1 },
	says = says,
	talks = false,
})
