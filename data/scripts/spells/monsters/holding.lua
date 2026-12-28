-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What holds, frightens or puts a hex on who is reached.
-- How to write one: README.md in this folder.

local areas = include("areas")

monster_spell("boss lesser hex", { aim = "target", effect = "stun", hexes = "lesser" })
monster_spell("bloodjaw fear", { aim = "target", effect = "ghost smoke", frightens = 2 })
monster_spell("bloodjaw root", { aim = "target", effect = "roots", roots = 2 })
monster_spell("fear", { aim = "target", effect = "blue ghost", frightens = 3 })

monster_spell("king zelos hex beam", {
	aim = "ahead", area = areas.wave(1, 1, 1, 1, 1, 1, 1, 1, 1), element = "death", effect = "death area",
	hexes = "greater",
})

monster_spell("root", { aim = "target", effect = "roots", missile = "leafstar", roots = 3 })

monster_spell("root wave", {
	aim = "target", area = areas.wave(1, 1, 3, 3, 3, 5, 5, 5, 7), effect = "roots", roots = 3,
})

-- The one it has now gets worse: lesser, intense and then greater.
monster_spell("growing hex", { aim = "target", effect = "stun", hexes = "worse" })

-- Taught to the last monster of the Soul Pit as it is oppressive.
monster_spell("soulpit powerless", { aim = "target", effect = "explosion hit", powerless = 3 })
