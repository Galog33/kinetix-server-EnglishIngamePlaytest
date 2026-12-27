monster("Minotaur Cult Prophet", {
	health = 1700, experience = 1100, speed = 120,
	outfit = { look = 23 },
	corpse = 5981,
	pushes_creatures = false,

	bestiary = {
		number = 1509, class = "humanoid", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Minotaurs Cult Cave",
	},

	steady = 95,
	avoids = { "fire", "energy", "poison" },
	events = { "MinotaurCultTaskDeath" },

	says = { "Bow to the power of the iron bull!" },

	loot = {
		{ "gold coin", count = 150 },
		{ "cowbell", chance = 18.57 },
		{ "moonlight rod", chance = 8.48 },
		{ "cultish robe", chance = 15.45 },
		{ "great health potion", chance = 7.07 },
		{ "great mana potion", chance = 16.81 },
		{ "gold ingot", chance = 1.12 },
		{ "small ruby", chance = 7.16 },
		{ "small topaz", chance = 7.65 },
		{ "yellow gem", chance = 0.49 },
		{ "platinum coin", chance = 67.04, count = 3 },
		{ "small emerald", chance = 11.16 },
		{ "small diamond", chance = 2.9, count = 2 },
		{ "small amethyst", chance = 6.68, count = 2 },
		{ "red piece of cloth", chance = 0.63 },
		{ 3098, chance = 6.73 }, -- ring of healing
		{ 3039, chance = 0.39 }, -- red gem
		{ "meat", chance = 8.04 },
		{ "ham", chance = 60.14 },
		{ "minotaur leather", chance = 14.23 },
		{ "minotaur horn", chance = 18.27, count = 2 },
	},

	resists = { energy = 20, earth = 20, ice = -10, holy = 10, death = -5 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 240 } },
		{ element = "energy", damage = { 200, 350 }, chance = 15, range = 7, effect = "energy hit", missile = "energy" },
		{ element = "fire", damage = { 200, 350 }, chance = 15, range = 7, radius = 1, effect = "fire area", missile = "fire", aim = "target" },
	},

	armor = 28, defense = 15, mitigation = 1.1,
	defenses = {
		{ "minotaur cult prophet mass healing", chance = 20 },
	},
})
