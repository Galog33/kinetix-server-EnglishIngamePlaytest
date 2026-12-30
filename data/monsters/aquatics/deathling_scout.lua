monster("Deathling Scout", {
	health = 7200, experience = 6300, speed = 155,
	outfit = { look = 1073 },
	corpse = 28629,

	bestiary = {
		number = 1667, class = "aquatic", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Deepling Ancestorial Grounds and Sunken Temple.",
	},

	flees_below = 20,
	prefers = { nearest = 100 },
	avoids = { "energy", "poison" },
	side = "deathling", fights = { "player", "deepling" },

	says = { "VBOX°O", 'O(J-"LJ-T =|-°' },

	loot = {
		{ "crystalline arrow", chance = 25.26, count = 25 },
		{ "vortex bolt", chance = 21.34, count = 25 },
		{ "small emerald", chance = 20.91, count = 12 },
		{ "deepling warts", chance = 20.28, count = 4 },
		{ "deeptags", chance = 15.1 },
		{ "deepling filet", chance = 14.63 },
		{ "small enchanted sapphire", chance = 13, count = 8 },
		{ "deepling ridge", chance = 11.24 },
		{ "great mana potion", chance = 10 },
		{ "great health potion", chance = 10 },
		{ "heavy trident", chance = 6.62 },
		{ "eye of a deepling", chance = 6.07 },
		{ "warrior's shield", chance = 3.63 },
		{ "warrior's axe", chance = 3.47 },
		{ 3052, chance = 3 }, -- life ring
		{ "fish fin", chance = 0.92 },
		{ "necklace of the deep", chance = 0.44 },
	},

	resists = { energy = -10, earth = -10, fire = 100, drown = 100, ice = 100, death = 10 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 300 }, effect = "blood" },
		{ element = "physical", damage = { 200, 400 }, every = 4, chance = 15, range = 5, missile = "hunting spear" },
		{ element = "physical", damage = { 150, 300 }, every = 4, chance = 15, range = 5, missile = "large rock" },
		{ element = "earth", damage = { 350, 550 }, every = 4, chance = 10, radius = 3, effect = "poff" },
	},

	armor = 72, defense = 72, mitigation = 2.99,
})
