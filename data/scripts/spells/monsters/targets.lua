-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What monsters do to who they are after, and around it.
-- How to write one: README.md in this folder.

local areas = include("areas")

monster_spell("mantosaurus ring", {
	aim = "target",
	area = {
		". . . . . x . . . . .",
		". . . . x x x . . . .",
		". . . x . . . x . . .",
		". . x . . . . . x . .",
		". x . . . . . . . x .",
		"x x . . . o . . . x x",
		". x . . . . . . . x .",
		". . x . . . . . x . .",
		". . . x . . . x . . .",
		". . . . x x x . . . .",
		". . . . . x . . . . .",
	},
	element = "earth", effect = "poison hit",
})

monster_spell("nagadeathattack", { aim = "target", element = "death", effect = "death area", missile = "death" })

monster_spell("quararaidershoot", {
	aim = "target", area = areas.circle1, element = "death", effect = "death area", missile = "snowball",
})

monster_spell("targetfirering", { aim = "target", area = areas.corners, element = "fire", effect = "explosion hit" })

monster_spell("undertaker square explosion", {
	aim = "target", area = areas.square1, element = "earth", effect = "poison hit",
})
