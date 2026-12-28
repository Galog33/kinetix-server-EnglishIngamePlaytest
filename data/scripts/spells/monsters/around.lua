-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What monsters do around themselves.
-- How to write one: README.md in this folder.

local areas = include("areas")

monster_spell("arachnophobicawavedice", { area = areas.wave(1, 1, 3), element = "drown", effect = 27 })
monster_spell("arachnophobicawaveenergy", { area = areas.narrow_wave, element = "energy", effect = "energy area" })
monster_spell("blast ring", { area = areas.ring, element = "fire", effect = "yellow smoke" })
monster_spell("boulder ring", { area = areas.ring, element = "earth", effect = "stone storm" })
monster_spell("bulltaur avalanche", { area = areas.circle3, element = "ice", effect = "ice area" })
monster_spell("bulltaur explosion", { area = areas.circle2, element = "holy", effect = "holy" })
monster_spell("djinn cancel invisibility", { area = areas.circle3, cures = "invisibility" })
monster_spell("emerald tortoise large ring", { area = areas.thick_ring4, element = "energy", effect = "blue spark" })
monster_spell("emerald tortoise small explosion", { area = areas.square1, element = "energy", effect = "blue spark" })
monster_spell("emerald tortoise small ring", { area = areas.ring2, element = "energy", effect = "blue spark" })
monster_spell("energy ring", { area = areas.ring, element = "energy", effect = "energy hit" })
monster_spell("firering", { area = areas.small_ring, element = "fire", effect = "fire attack" })
monster_spell("firex", { area = areas.corners, element = "fire", effect = "fire attack" })

monster_spell("gorerilla large ring", {
	area = {
		". . x x x . .",
		". x x x x x .",
		"x x . . . x x",
		"x x . o . x x",
		"x x . . . x x",
		". x x x x x .",
		". . x x x . .",
	},
	element = "physical", effect = "explosion",
})

monster_spell("bloodjaw ring", { area = areas.thick_ring6, element = "life drain", effect = "blood" })
monster_spell("gorerilla small ring", { area = areas.ring2, element = "physical", effect = "explosion" })
monster_spell("headpecker explosion", { area = areas.square1, element = "earth", effect = "poison hit" })
monster_spell("largeblackring", { area = areas.thick_ring6, element = "death", effect = "black smoke" })
monster_spell("largedeathring", { area = areas.thick_ring6, element = "death", effect = "death area" })
monster_spell("largefirering", { area = areas.thick_ring6, element = "fire", effect = "fire attack" })
monster_spell("largeholyring", { area = areas.thick_ring6, element = "holy" })
monster_spell("largeicering", { area = areas.thick_ring6, element = "ice", effect = "ice area" })
monster_spell("largepinkring", { area = areas.thick_ring6, element = "energy", effect = 221 })
monster_spell("largepoisonring", { area = areas.thick_ring6, element = "earth", effect = "green rings" })
monster_spell("largeredring", { area = areas.thick_ring6, element = "physical", effect = "red smoke" })
monster_spell("lavafungus ring", { area = areas.small_ring, element = "fire", effect = "explosion hit" })
monster_spell("lavafungus x wave", { area = areas.corners, element = "fire", effect = "explosion hit" })

monster_spell("lloyd wave3", {
	area = {
		". x .",
		"x + x",
		". x .",
	},
	element = "energy", effect = "pink spark",
})

monster_spell("lord azaram wave", {
	element = "earth", effect = "poison hit",
	either = {
		{ area = areas.wave(1, 1, 3, 3) },
		{ area = areas.wave(1, 1, 3, 3, 5, 5, 5) },
	},
})

monster_spell("mana leechMY", { area = areas.circle1, element = "mana drain", effect = "poison hit" })

monster_spell("mercurial menace ring", {
	area = {
		". . x x x . .",
		". x x x x x .",
		"x x x . x x x",
		"x x . o . x x",
		"x x x . x x x",
		". x x x x x .",
		". . x x x . .",
	},
	element = "energy", effect = "purple smoke",
})

monster_spell("nighthunter wave", { area = areas.wave3, element = "earth", effect = "poison hit" })
monster_spell("noxious ripptor wave", { area = areas.wave(1, 1, 3, 3), element = "earth", effect = "poison hit" })

monster_spell("quaracrossdeath", {
	area = {
		". . . x . . .",
		". . . x . . .",
		". . . x . . .",
		"x x x + x x x",
		". . . x . . .",
		". . . x . . .",
		". . . x . . .",
	},
	element = "life drain", effect = "death area",
})

monster_spell("quaralargeicering", { area = areas.thick_ring4, element = "ice", effect = "ice area" })

monster_spell("quaraseamonster", {
	area = {
		"x . x",
		". . .",
		". x .",
		". + .",
	},
	element = "ice", effect = "water creature",
})

monster_spell("quarasmallicering", {
	area = {
		". x x x .",
		"x x x x x",
		"x x + x x",
		"x x x x x",
		". x x x .",
	},
	element = "ice", effect = "ice area",
})

monster_spell("quarasmokedeath", { area = areas.circle3, element = "death", effect = "black smoke" })

monster_spell("quarawatersplash", {
	area = {
		". . x .",
		"x . + .",
		". . . x",
		". x . .",
	},
	element = "ice", effect = "water splash",
})

monster_spell("renegade knight", { area = areas.square1, element = "physical", effect = "blocked hit" })
monster_spell("rotthligexplo", { area = areas.square1, element = "physical", effect = "explosion" })

monster_spell("rotthligholyulus", {
	area = {
		". . . . . x . . . . .",
		". . . x x x x x . . .",
		". . x x x x x x x . .",
		". x x x . . . x x x .",
		". x x . . . . . x x .",
		"x x x . . o . . x x x",
		". x x . . . . . x x .",
		". x x x . . . x x x .",
		". . x x x x x x x . .",
		". . . x x x x x . . .",
		". . . . . x . . . . .",
	},
	element = "holy", effect = "holy area",
})

monster_spell("rotthligulus", {
	area = {
		". . . x x x . . .",
		". . x x x x x . .",
		". x x . . . x x .",
		"x x . . . . . x x",
		"x x . . o . . x x",
		"x x . . . . . x x",
		". x x . . . x x .",
		". . x x x x x . .",
		". . . x x x . . .",
	},
	element = "physical", effect = "blocked hit",
})

monster_spell("sabretooth wave", {
	area = {
		"x x x x x x x x x x x x x",
		". . x x x x x x x x x . .",
		". . . . x x o x x . . . .",
	},
	element = "fire", effect = "burning",
})

monster_spell("sulphur spouter wave", { area = areas.wave3, element = "death", effect = "death area" })
monster_spell("thunderstorm ring", { area = areas.ring, element = "energy", effect = "big clouds" })

monster_spell("timira explosion", {
	element = "fire", effect = "burning",
	either = {
		{ area = {
			". . . x . . .",
			". . x x x . .",
			". x x x x x .",
			"x x x o x x x",
			". x x x x x .",
			". . x x x . .",
			". . . x . . .",
		} },
		{ area = areas.circle6 },
	},
})

monster_spell("timira fire ring", {
	element = "fire", effect = "burning",
	either = {
		{ area = areas.ring3 },
		{ area = areas.ring4 },
		{ area = areas.ring6 },
	},
})

monster_spell("unchained fire explosion", { area = areas.circle6, element = "fire", effect = "red magic" })
monster_spell("urmahlulluring", { area = areas.small_ring, element = "fire", effect = "fire area" })
monster_spell("vile grandmaster", { area = areas.circle3, element = "physical", effect = "groundshaker" })
monster_spell("warden ring", { area = areas.small_ring, element = "earth", effect = "groundshaker" })
monster_spell("warden x", { area = areas.corners, element = "earth", effect = "groundshaker" })
monster_spell("werecrocodile fire ring", { area = areas.ring6, element = "fire", effect = "burning" })

monster_spell("white weretiger ice ring", {
	element = "ice", effect = "ice area",
	either = {
		{ area = areas.ring3 },
		{ area = areas.ring4 },
		{ area = areas.ring6 },
	},
})

monster_spell("Ice Crystal Bomb", { area = areas.circle2, element = "ice", effect = "giant ice" })
