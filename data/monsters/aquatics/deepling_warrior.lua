monster("Deepling Warrior", {
	health = 1600, experience = 1500, speed = 145,
	outfit = { look = 441 },
	corpse = 13712,

	bestiary = {
		number = 769, class = "aquatic", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Fiehonja.",
	},

	flees_below = 30, steady = 70,
	avoids = { "energy", "poison" },
	side = "deepling", fights = { "player", "deathling" },

	says = { "Jou wjil ajll djie!" },

	loot = {
		{ "gold coin", chance = 60, count = 100 },
		{ "gold coin", chance = 60, count = 80 },
		{ "deepling filet", chance = 15.285 },
		{ "deeptags", chance = 14.975 },
		{ "deepling ridge", chance = 11.111 },
		{ "great mana potion", chance = 10.21 },
		{ "deepling warts", chance = 10.04 },
		{ "great health potion", chance = 10.03 },
		{ "vortex bolt", chance = 3.431, count = 5 },
		{ "small emerald", chance = 3.104 },
		{ 3052, chance = 3.001 }, -- life ring
		{ "heavy trident", chance = 0.999 },
		{ "fish fin", chance = 0.87 },
		{ "warrior's shield", chance = 0.61 },
		{ "eye of a deepling", chance = 0.61 },
		{ "warrior's axe", chance = 0.51 },
	},

	resists = { energy = -10, earth = -10, fire = 100, drown = 100, ice = 100, death = 10 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 300 }, effect = "blood" },
		{ element = "physical", damage = { 0, 290 }, chance = 20, range = 7, missile = "whirling axe" },
	},

	armor = 40, defense = 25, mitigation = 1.26,
	defenses = {
		{ heals = { 50, 150 }, chance = 15, effect = "blue magic" },
	},
})
