-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What monsters send ahead of them.
-- How to write one: README.md in this folder.

local areas = include("areas")

monster_spell("abyssador poison wave", {
	aim = "ahead", area = areas.wave(1, 1, 1, 1, 3), element = "earth", effect = "plant attack",
})

monster_spell("aftershock wave", {
	aim = "ahead", area = areas.wave(1, 1, 3, 3, 3, 5, 5, 5, 7), element = "physical", effect = "teleport",
})

monster_spell("anomaly wave", {
	aim = "ahead", area = areas.wave(1, 1, 3, 3, 3, 5, 5, 5), element = "physical", effect = "energy area",
})

monster_spell("askarak wave", {
	aim = "ahead", area = areas.wave(1, 1, 3, 3), element = "earth", effect = "green rings",
})

monster_spell("big death wave", {
	aim = "ahead", area = areas.wave(1, 1, 3, 3, 3, 5, 5, 5, 7), element = "death", effect = "death area",
})

monster_spell("big energy purple wave", {
	aim = "ahead", area = areas.wave(1, 1, 3, 3, 3, 5, 5, 5, 7), element = "fire", effect = "purple energy",
})

monster_spell("big energy purple wave2", {
	aim = "ahead", area = areas.wave(1, 1, 3, 3, 3, 5, 5, 5, 7), element = "energy", effect = "purple energy",
})

monster_spell("big energy wave", {
	aim = "ahead", area = areas.wave(1, 1, 3, 3, 3, 5, 5, 5, 7), element = "energy", effect = "energy area",
})

monster_spell("big explosion wave", {
	aim = "ahead", area = areas.wave(1, 1, 3, 3, 3, 5, 5, 5, 7), element = "physical", effect = "explosion",
})

monster_spell("big lifedrain wave", {
	aim = "ahead", area = areas.wave(1, 1, 3, 3, 3, 5, 5, 5, 7), element = "life drain", effect = "red magic",
})

monster_spell("brimstone bug wave", {
	aim = "ahead", area = areas.wave(1, 1, 3, 3, 3, 5), element = "earth", effect = "yellow rings",
})

monster_spell("bulltaurewave", {
	aim = "ahead", area = areas.wave(1, 1, 3, 5, 5), element = "energy", effect = "purple energy",
})

monster_spell("corym vanguard wave", {
	aim = "ahead", area = areas.wave(1, 1, 1, 1, 3), element = "earth", effect = "green rings",
})

monster_spell("crystal wolf wave", {
	aim = "ahead", area = areas.wave(1, 1, 3), element = "physical", effect = "stones",
})

monster_spell("death beam", { aim = "ahead", area = areas.beam[7], element = "death", effect = "death area" })
monster_spell("devourer death wave", { aim = "ahead", area = areas.wave3, element = "death", effect = "death area" })

monster_spell("devourer wave", {
	aim = "ahead", area = areas.wave(1, 1, 3, 3, 3, 5), element = "earth", effect = "small plants",
})

monster_spell("dragonling wave", {
	aim = "ahead", area = areas.wave(1, 1, 3, 3, 3, 5), element = "fire", effect = "burning",
})

monster_spell("dread intruder wave", {
	aim = "ahead", area = areas.wave(1, 1, 3, 3, 5, 5, 7, 7, 7, 9, 9, 9), element = "energy",
	effect = "purple energy",
})

monster_spell("dread rcircle", {
	aim = "ahead",
	area = {
		". . x x x . .",
		". x . . . x .",
		"x . . + . . x",
		"x . . . . . x",
		"x . . . . . x",
		". x . . . x .",
		". . x x x . .",
	},
	element = "life drain", effect = "blood",
})

monster_spell("earth beamMY", {
	aim = "ahead",
	area = {
		"x",
		".",
		"x",
		".",
		"x",
		".",
		"o",
	},
	element = "earth", effect = "small plants",
})

monster_spell("elder wyrm wave", {
	aim = "ahead", area = areas.wave(1, 1, 3, 3, 3, 5), element = "life drain", effect = "black smoke",
})

monster_spell("energy waveT", {
	aim = "ahead", area = areas.wave(1, 1, 1, 1, 3), element = "energy", effect = "energy hit",
})

monster_spell("explosion wave", {
	aim = "ahead", area = areas.wave(1, 1, 3, 3), element = "physical", effect = "explosion hit",
})

monster_spell("ghastly dragon wave", {
	aim = "ahead", area = areas.wave(1, 1, 1, 3, 3), element = "death", effect = "energy loss",
})

monster_spell("girtablilu poison wave", {
	aim = "ahead", area = areas.wave(1, 1, 3, 3), element = "earth", effect = "poison hit",
})

monster_spell("hot dog wave", {
	aim = "ahead", area = areas.wave(1, 1, 1, 3, 3), element = "fire", effect = "burning",
})

monster_spell("iksyapunacwave", {
	aim = "ahead", area = areas.wave(1, 1, 1, 3, 3, 3), element = "physical", effect = "groundshaker",
})

monster_spell("katex deathT", { aim = "ahead", area = areas.wave(1, 1, 3), element = "death", effect = "death area" })

monster_spell("kraknaknork explosion wave", {
	aim = "ahead", area = areas.wave(1, 1, 3), element = "physical", effect = "explosion",
})

monster_spell("kraknaknork ice wave", {
	aim = "ahead", area = areas.wave(1, 3, 5), element = "ice", effect = "ice area",
})

monster_spell("kraknaknork poison wave", {
	aim = "ahead", area = areas.wave(1, 1, 3, 3), element = "earth", effect = "small plants",
})

monster_spell("lisa wave", {
	aim = "ahead", area = areas.wave(1, 1, 3, 3), element = "earth", effect = "green rings",
})

monster_spell("lleech waveT", { aim = "ahead", area = areas.wave(1, 1, 3), element = "life drain", effect = "blood" })

monster_spell("lloyd wave", {
	aim = "ahead",
	area = {
		". x . . . x .",
		"x . . . . . x",
		". x . . . x .",
		". . x + x . .",
	},
	element = "energy", effect = "pink spark",
})

monster_spell("lloyd wave2", {
	aim = "ahead",
	area = {
		"x x x",
		"x . x",
		"x . x",
		"x + x",
	},
	element = "energy", effect = "pink spark",
})

monster_spell("magma crawler wave", {
	aim = "ahead", area = areas.wave(1, 1, 3), element = "fire", effect = "fire attack",
})

monster_spell("makarawatersplash", { aim = "ahead", area = areas.wave3, element = "ice", effect = "water splash" })

monster_spell("mitmahseekwave", {
	aim = "ahead", area = areas.wave(1, 1, 1, 3, 3, 3, 5), element = "energy", effect = "purple smoke",
})

monster_spell("nagadeath", {
	aim = "ahead",
	area = {
		"x x x",
		"x x x",
		". x .",
		". o .",
		diagonal = {
			"x x . .",
			"x x . .",
			". . x .",
			". . . o",
		},
	},
	element = "death", effect = "death area",
})

monster_spell("omrafir wave", {
	aim = "ahead", area = areas.wave(1, 1, 3, 3), element = "fire", effect = "explosion hit",
})

monster_spell("orewalker wave", {
	aim = "ahead", area = areas.wave(1, 1, 1, 3), element = "mana drain", effect = "death area",
})

monster_spell("plaguesmith wave", {
	aim = "ahead", area = areas.wave(1, 1, 1, 3, 3), element = "life drain", effect = "yellow rings",
})

monster_spell("reality reaver wave", {
	aim = "ahead", area = areas.wave(1, 1, 3, 3, 3, 5, 5, 5, 5, 7, 7), element = "energy",
	effect = "energy hit",
})

monster_spell("rupture wave", {
	aim = "ahead", area = areas.wave(1, 1, 3, 3, 3, 5, 5, 5, 7), element = "physical",
	effect = "purple energy",
})

monster_spell("rustheap golem wave", {
	aim = "ahead", area = areas.wave3, element = "life drain", effect = "black smoke",
})

monster_spell("seacrest serpent wave", {
	aim = "ahead", area = areas.wave(1, 1, 3, 3, 3, 5), element = "ice", effect = "water splash",
})

monster_spell("shaburak wave", {
	aim = "ahead", area = areas.wave(1, 1, 3, 3), element = "fire", effect = "fire attack",
})

monster_spell("souleater wave", {
	aim = "ahead", area = areas.wave(1, 1, 3, 3), element = "life drain", effect = "red sound",
})

monster_spell("wave t", { aim = "ahead", area = areas.wave(1, 1, 3), element = "earth", effect = "green rings" })

monster_spell("werelion wave", {
	aim = "ahead", area = areas.wave(1, 3, 5), element = "physical", effect = "hit area",
})

monster_spell("wyrm wave", {
	aim = "ahead", area = areas.wave(1, 1, 3, 3, 3, 5), element = "energy", effect = "purple energy",
})
