monster("Tunnel Tyrant", {
	health = 5200, experience = 4420, speed = 120,
	outfit = { look = 1035 },
	corpse = 27555,

	bestiary = {
		number = 1545, class = "vermin", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Warzone 5",
	},

	retarget = { every = 10, chance = 10 },

	says = { "naps naps naps", "gzzzz gzzzzzzz gzzzzzzzz" },

	loot = {
		{ "tunnel tyrant shell", chance = 22.8 },
		{ "tunnel tyrant head", chance = 14 },
		{ "small enchanted sapphire", chance = 11.91 },
		{ "lump of dirt", chance = 10.19 },
		{ "small enchanted ruby", chance = 9.04 },
		{ "violet gem", chance = 7.75 },
		{ "blue gem", chance = 3.01 },
		{ 23508, chance = 3.01 }, -- energy vein
		{ "green gem", chance = 2.3 },
		{ "suspicious device", chance = 1.85 },
		{ "crystal mace", chance = 1.58 },
		{ "crystalline armor", chance = 0.86 },
	},

	resists = { energy = 20, ice = -30 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 400 } },
		{ "stalagmite rune", damage = { 190, 300 }, chance = 15, range = 7 },
		{ element = "death", damage = { 70, 160 }, chance = 15, range = 3, length = 6, spread = 3, effect = "death area" },
		{ element = "fire", damage = { 90, 160 }, chance = 15, range = 3, length = 6, spread = 3, effect = "burning" },
		{ "stone shower rune", damage = { 230, 450 }, chance = 10, range = 7 },
	},

	armor = 76, defense = 5, mitigation = 2.9,
})
