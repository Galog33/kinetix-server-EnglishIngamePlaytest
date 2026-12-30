monster("Neutral Deepling Warrior", {
	health = 1600, experience = 1500, speed = 145,
	outfit = { look = 441 },
	corpse = 13712,

	prefers = { nearest = 100 },
	flees_below = 30, steady = 70,
	avoids = { "energy", "poison" },

	loot = {
		{ "gold coin" },
		{ "deepling ridge", chance = 12.9 },
		{ "deepling filet", chance = 11.2 },
		{ "great health potion", chance = 10.7 },
		{ "deepling warts", chance = 10.1 },
		{ "deeptags", chance = 10.1 },
		{ "great mana potion", chance = 8.99 },
		{ 3052, chance = 2.81 }, -- life ring
		{ "vortex bolt", chance = 2.25 },
		{ "warrior's axe", chance = 1.12 },
		{ "small emerald", chance = 1.12 },
	},

	resists = { energy = -10, earth = -10, fire = 100, drown = 100, ice = 100, death = 10 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 300 } },
		{ element = "physical", damage = { 0, 290 }, chance = 20, range = 7, missile = "whirling axe" },
	},

	armor = 25, defense = 25,
	defenses = {
		{ heals = { 50, 150 }, chance = 15, effect = "blue magic" },
	},
})
