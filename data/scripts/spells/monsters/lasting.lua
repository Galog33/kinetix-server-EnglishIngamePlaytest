-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What goes on hurting for a while: curses, fire, poison and the like.
-- How to write one: README.md in this folder.

local areas = include("areas")

monster_spell("blightwalker curse", {
	area = areas.burst6, element = "death", effect = "small clouds",
	over_time = { condition = "curse", every = 4, first = 1, grows = 1.2, times = 27 },
})

monster_spell("charged energy elemental electrify", {
	area = areas.circle3, element = "energy", effect = "blocked hit",
	over_time = { condition = "energy", every = 10, times = 4, each = 25 },
})

monster_spell("choking fear drown", {
	area = areas.burst6, element = "drown", effect = "bubbles",
	over_time = { condition = "drowning", every = 5, times = 50, each = 20 },
})

monster_spell("cliff strider electrify", {
	aim = "target", element = "energy", effect = "purple energy", missile = "energy ball",
	over_time = { condition = "energy", every = 10, times = 20, each = 25 },
})

monster_spell("death blob curse", {
	aim = "target", element = "death", effect = "small clouds", missile = "sudden death",
	over_time = { condition = "curse", every = 4, first = 2, grows = 1.2, times = 19 },
})

monster_spell("djinn electrify", {
	aim = "target", element = "energy", effect = "energy hit", missile = "energy",
	over_time = { condition = "energy", every = 10, times = 3, each = 25 },
})

monster_spell("draken abomination curse", {
	aim = "target", element = "death", effect = "small clouds", missile = "death",
	over_time = { condition = "curse", every = 4, first = { 15, 30 }, grows = 1.2, times = 9 },
})

monster_spell("energy elemental electrify", {
	area = areas.circle3, element = "energy", effect = "blocked hit",
	over_time = { condition = "energy", every = 10, times = 7, each = 25 },
})

monster_spell("ferumbras electrify", {
	area = areas.circle4, element = "energy", effect = "energy hit",
	over_time = { condition = "energy", every = 10, times = 20, each = 25 },
})

monster_spell("ferumbras soulfire", {
	aim = "target",
	area = {
		". . . . . x . . . . .",
		". . . x x x x x . . .",
		". . x x x x x x x . .",
		". x x x x x x x x x .",
		". x x x x x x x x x .",
		"x x x x x o x x x x x",
		". x x x x x x x x x .",
		". x x x x x x x x x .",
		". . x x x x x x x . .",
		". . . x x x x x . . .",
		". . . . . x . . . . .",
	},
	element = "fire", effect = "fire area", missile = "fire",
	over_time = { condition = "fire", every = 9, times = 50, each = 10 },
})

monster_spell("ghastly dragon curse", {
	aim = "target", element = "death", effect = "small clouds", missile = "death",
	over_time = { condition = "curse", every = 4, first = { 40, 170 }, grows = 1.2, times = { 5, 7 } },
})

monster_spell("ghoulish hyaena wave", {
	aim = "ahead", area = areas.wave(1, 1, 3), effect = "poison area",
	over_time = { condition = "poison", every = 4, hits = { 3, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1 } },
})

monster_spell("hellfire fighter soulfire", {
	area = areas.burst6, element = "fire", effect = "fire attack",
	over_time = { condition = "fire", every = 9, times = 20, each = 10 },
})

monster_spell("hellspawn soulfire", {
	element = "fire", effect = "explosion hit", missile = "sudden death",
	over_time = { condition = "fire", every = 9, times = 26, each = 10 },
})

monster_spell("hirintror freeze", {
	area = areas.burst6, effect = "ice tornado",
	over_time = { condition = "freezing", every = 8, times = 25, each = 8 },
})

monster_spell("lancer beetle curse", {
	aim = "target", element = "death", missile = "sudden death",
	over_time = { condition = "curse", every = 4, first = 1, grows = 1.2, times = 23 },
})

monster_spell("lava golem soulfire", {
	area = areas.circle2, element = "fire", effect = "explosion hit",
	over_time = { condition = "fire", every = 9, times = 40, each = 10 },
})

monster_spell("lizard magistratus curse", {
	aim = "target", element = "death", effect = "small clouds", missile = "death",
	over_time = { condition = "curse", every = 4, first = 2, grows = 1.2, times = 21 },
})

monster_spell("magma crawler soulfire", {
	area = areas.circle2, element = "fire", effect = "explosion hit",
	over_time = { condition = "fire", every = 9, times = 20, each = 10 },
})

monster_spell("massive energy elemental electrify", {
	area = areas.circle3, element = "energy", effect = "blocked hit",
	over_time = { condition = "energy", every = 10, times = 10, each = 25 },
})

monster_spell("massive fire elemental soulfire", {
	area = areas.burst6, element = "fire", effect = "red magic",
	over_time = { condition = "fire", every = 9, times = 20, each = 10 },
})

monster_spell("metal gargoyle curse", {
	aim = "target", element = "death", missile = "sudden death",
	over_time = { condition = "curse", every = 4, first = 2.32, grows = 1.2, times = 24 },
})

monster_spell("mutated bat curse", {
	aim = "ahead", area = areas.wave(1, 1, 3, 3, 3, 5, 5, 5, 5, 7, 7), element = "death",
	effect = "small clouds", missile = "death",
	over_time = { condition = "curse", every = 4, first = { 2, 4 }, grows = 1.2, times = 10 },
})

monster_spell("phantasm drown", {
	aim = "ahead", area = areas.wave(1, 1, 3, 3, 3, 5, 5, 5), element = "drown", effect = "blue magic",
	over_time = { condition = "drowning", every = 5, times = 20, each = 20 },
})

monster_spell("quara constrictor electrify", {
	aim = "target", element = "energy", effect = "energy hit", missile = "energy",
	over_time = { condition = "energy", every = 10, times = 3, each = 25 },
})

monster_spell("quara constrictor freeze", {
	area = areas.square1, element = "ice", effect = "green rings",
	over_time = { condition = "freezing", every = 8, times = 10, each = 8 },
})

monster_spell("rustheap golem electrify", {
	aim = "target", area = areas.square1, element = "energy", effect = "hit area", missile = "energy",
	over_time = { condition = "energy", every = 10, times = 17, each = 25 },
})

monster_spell("sea serpent drown", {
	aim = "target", area = areas.square1, element = "drown", effect = "water splash", missile = "energy ball",
	over_time = { condition = "drowning", every = 5, times = 6, each = 20 },
})

monster_spell("souleater drown", {
	aim = "target", area = areas.circle2, element = "drown", effect = "death area", missile = "sudden death",
	over_time = { condition = "drowning", every = 5, times = 10, each = 20 },
})

monster_spell("spectre drown", {
	area = areas.circle3, element = "drown", effect = "green magic",
	over_time = { condition = "drowning", every = 5, times = 20, each = 20 },
})

monster_spell("tyrn electrify", {
	aim = "ahead", area = areas.beam[6], element = "energy", effect = "smoke",
	over_time = { condition = "energy", every = 10, times = 30, each = 25 },
})

monster_spell("undead dragon curse", {
	aim = "ahead", area = areas.wave(1, 1, 3, 3, 3, 5, 5, 5), element = "death", effect = "small clouds",
	over_time = { condition = "curse", every = 4, first = { 1, 2 }, grows = 1.2, times = 31 },
})

monster_spell("vulcongra soulfire", {
	area = areas.square1, element = "fire", effect = "burning",
	over_time = { condition = "fire", every = 9, times = 20, each = 10 },
})

monster_spell("war golem electrify", {
	aim = "target", element = "energy", effect = "energy hit", missile = "energy ball",
	over_time = { condition = "energy", every = 10, times = 8, each = 25 },
})

monster_spell("young sea serpent drown", {
	aim = "target", area = areas.square1, element = "drown", effect = "water splash",
	over_time = { condition = "drowning", every = 5, times = 6, each = 20 },
})
