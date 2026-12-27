-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What makes who is reached walk slower.
-- How to write one: README.md in this folder.

local areas = include("areas")

monster_spell("bullwark paralyze", {
	aim = "ahead", area = areas.short_wave, effect = "blocked hit", slows = { by = { 0.55, 0.7 }, lasts = 5 },
})

monster_spell("defiler paralyze 1", {
	area = areas.burst6, effect = "poison hit", slows = { by = { 0.85, 0.9 }, lasts = 20 },
})

monster_spell("defiler paralyze 2", {
	area = areas.square1, effect = "poison area", slows = { by = { 0.85, 0.9 }, lasts = 20 },
})

monster_spell("defiler paralyze 3", {
	aim = "ahead", area = areas.wave(1, 1, 3, 3, 3, 5, 5, 5, 7), effect = "small clouds",
	slows = { by = { 0.85, 0.9 }, lasts = 20 },
})

monster_spell("demon paralyze", {
	aim = "target", effect = "small clouds", missile = "sudden death",
	slows = { by = { 0.3, 0.45 }, lasts = 25 },
})

monster_spell("devourer paralyze", {
	area = areas.square1, effect = "poison area", slows = { by = { 0.55, 0.75 }, lasts = 20 },
})

monster_spell("frazzlemaw paralyze", {
	area = areas.circle4, effect = "red magic", slows = { by = { 0.6, 0.8 }, lasts = 20 },
})

monster_spell("gaz'haragoth paralyze", {
	area = areas.circle4, effect = "stun", slows = { by = { 0.55, 0.85 }, lasts = 20 },
})

monster_spell("ghastly dragon paralyze", {
	aim = "target", effect = "bats", slows = { by = { 0.8, 0.9 }, lasts = 20 },
})

monster_spell("glooth fairy paralyze", {
	area = areas.burst6, effect = "poison hit", slows = { by = { 0.6, 0.8 }, lasts = 20 },
})

monster_spell("haunted treeling paralyze", {
	aim = "ahead", area = areas.beam[6], effect = "small plants", slows = { by = { 0.55, 0.75 }, lasts = 20 },
})

monster_spell("ice golem paralyze", {
	aim = "ahead", area = areas.beam[8], effect = "ice area", slows = { by = { 0.35, 0.45 }, lasts = 20 },
})

monster_spell("lisa paralyze", {
	area = areas.circle3, effect = "red magic", slows = { by = { 0.55, 0.75 }, lasts = 20 },
})

monster_spell("medusa paralyze", {
	aim = "target", area = areas.burst6, effect = "poff", missile = "earth",
	slows = { by = { 0.45, 0.5 }, lasts = 20 },
})

monster_spell("minotaur amazon paralyze", {
	aim = "ahead", area = areas.wave3, effect = "poff", slows = { by = { 0.4, 0.7 }, lasts = 10 },
})

monster_spell("mutated rat paralyze", {
	aim = "target", effect = "poison area", missile = "poison", slows = { by = { 0.2, 0.45 }, lasts = 20 },
})

monster_spell("nightstalker paralyze", {
	aim = "target", effect = "sleep", missile = "sudden death", slows = { by = { 0.7, 0.9 }, lasts = 20 },
})

monster_spell("rot elemental paralyze", {
	area = areas.circle2, effect = "green sound", slows = { by = { 0.45, 0.65 }, lasts = 20 },
})

monster_spell("shlorg paralyze", {
	aim = "target", area = areas.square1, effect = "small plants", missile = "poison",
	slows = { by = { 0.4, 0.55 }, lasts = 20 },
})

monster_spell("the welter paralyze", {
	area = areas.burst6, effect = "green magic", slows = { by = { 0.7, 0.9 }, lasts = 20 },
})

monster_spell("undead jester paralyze", {
	aim = "ahead", area = areas.wave(1, 1, 3, 3, 3, 5, 5, 5, 7), effect = 28,
	slows = { by = { 0.35, 0.5 }, lasts = 20 },
})

monster_spell("white pale paralyze", {
	aim = "ahead", area = areas.narrow_wave, effect = "hit area", slows = { by = { 0.6, 0.65 }, lasts = 20 },
})

monster_spell("white shade paralyze", {
	area = areas.circle2, effect = "hit area", slows = { by = { 0.3, 0.45 }, lasts = 20 },
})

monster_spell("woodling paralyze", {
	aim = "ahead", area = areas.wave(1, 1, 1, 1), effect = "energy loss",
	slows = { by = { 0.05, 0.1 }, lasts = 3 },
})

monster_spell("worm priestess paralyze", {
	aim = "ahead", area = areas.short_wave, effect = "hit area", slows = { by = { 0.4, 0.7 }, lasts = 10 },
})
