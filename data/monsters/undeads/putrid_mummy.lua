monster("Putrid Mummy", {
	health = 1500, experience = 900, speed = 85,
	outfit = { look = 976 },
	race = "undead",
	corpse = 6004,
	pushes_creatures = false,

	bestiary = {
		number = 1415, class = "undead", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Caverna Exanima.",
	},

	steady = 95,
	avoids = { "fire", "energy" },

	says = { "We will make you one of us!", "Come to mummy!" },

	loot = {
		{ "gold coin", chance = 60.87, count = 62 },
		{ "little bowl of myrrh", chance = 13.55 },
		{ "green bandage", chance = 9.88 },
		{ "single human eye", chance = 8.95 },
		{ "scarab coin", chance = 8.18, count = 3 },
		{ 12483, chance = 2.17 }, -- pharaoh banner
		{ "green gem", chance = 2.08 },
		{ "black pearl", chance = 1.28 },
		{ "poison dagger", chance = 0.408 },
		{ "stone skin amulet", chance = 0.0728 },
		{ "mini mummy", chance = 0.0035 }, -- ASSUMED(15.40): the chance
	},

	resists = { earth = 100, fire = -20, ice = 20, holy = -25, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 300 } },
		{ element = "earth", damage = { 100, 150 }, chance = 20, range = 1, effect = "biting plant", missile = "earth" },
		{ slows = { by = 0.226, lasts = 10 }, chance = 15, range = 7, effect = "death area", missile = "death" },
	},

	armor = 40, defense = 40, mitigation = 1.44,
	defenses = {
		{ heals = { 100, 150 }, chance = 10, effect = "blue magic" },
	},
})
