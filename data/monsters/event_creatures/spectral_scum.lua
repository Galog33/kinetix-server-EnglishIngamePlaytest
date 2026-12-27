monster("Spectral Scum", {
	health = 1, experience = 0, speed = 115,
	outfit = { look = 195 },
	race = "undead",
	corpse = 6070,
	pushable = true, pushes_creatures = false,

	retarget = { every = 5, chance = 8 },

	says = {
		"Booze! More booze!",
		"Harrr! Harrr!",
		"<Burp>",
		"<Fart>",
		"Nothing better than plundering and getting plastered!",
		"Yarrr!",
		"A pirate's unlife for me!",
	},

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ["life drain"] = 100, ice = 100, holy = 100, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = 0 },
		{ drunk = 10, every = 5, chance = 10, range = 2, effect = "poff" },
	},

	armor = 18, defense = 19,
})
