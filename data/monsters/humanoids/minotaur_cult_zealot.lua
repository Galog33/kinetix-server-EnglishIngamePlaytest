monster("Minotaur Cult Zealot", {
	health = 1800, experience = 1350, speed = 125,
	outfit = { look = 29 },
	corpse = 5983,
	pushes_creatures = false,

	bestiary = {
		number = 1510, class = "humanoid", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Minotaurs Cult Cave",
	},

	steady = 95,
	avoids = { "fire", "energy", "poison" },
	events = { "MinotaurCultTaskDeath" },

	loot = {
		{ "gold coin", count = 150 },
		{ "snakebite rod", chance = 11.67 },
		{ "taurus mace", chance = 5.36 },
		{ "cultish robe", chance = 9.2 },
		{ "purple robe", chance = 16.23 },
		{ "strong mana potion", chance = 10.66, count = 3 },
		{ "small ruby", chance = 2.03, count = 2 },
		{ "small topaz", chance = 2.68, count = 2 },
		{ "yellow gem", chance = 0.22 },
		{ "platinum coin", chance = 39.35, count = 3 },
		{ "small emerald", chance = 2.54, count = 2 },
		{ "small sapphire", chance = 2.17, count = 2 },
		{ "small diamond", chance = 2.9, count = 2 },
		{ "small amethyst", chance = 2.61, count = 2 },
		{ "red piece of cloth", chance = 2.46 },
		{ 3039, chance = 0.07 }, -- red gem
		{ "minotaur leather", chance = 4.78 },
		{ "minotaur horn", chance = 2.32, count = 2 },
	},

	resists = { fire = 20, ice = -10, holy = 10, death = -10 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 340 } },
		{ element = "physical", damage = { 90, 320 }, chance = 20, range = 7, missile = "whirling axe" },
	},

	armor = 35, defense = 30, mitigation = 1.37,
})
