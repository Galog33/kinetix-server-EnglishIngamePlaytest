monster("Stampor", {
	health = 1200, experience = 780, speed = 220,
	outfit = { look = 381 },
	corpse = 12325,

	bestiary = {
		number = 694, class = "reptile", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Stampor Cave on the Muggy Plains, Chyllfroest.",
	},

	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },

	shouts = { "KRRRRRNG" },

	loot = {
		{ "gold coin", chance = 94.5, count = 242 },
		{ "stampor talons", chance = 9.95, count = 2 },
		{ "platinum coin", chance = 9.92, count = 2 },
		{ "small topaz", chance = 7.94, count = 2 },
		{ "strong health potion", chance = 5, count = 2 },
		{ "strong mana potion", chance = 5, count = 2 },
		{ "stampor horn", chance = 4.92 },
		{ "hollow stampor hoof", chance = 3.02 },
		{ "war hammer", chance = 1.01 },
		{ "knight armor", chance = 0.87 },
		{ "spiked squelcher", chance = 0.16 },
	},

	resists = { energy = 30, fire = 20, ice = 10, holy = 50, death = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 130 } },
		{ element = "physical", damage = { 150, 280 }, chance = 15, radius = 3, effect = "groundshaker" },
		{ element = "life drain", damage = { 75, 100 }, chance = 15, missile = "small stone" },
		{ "stampor skill reducer", chance = 10, range = 5 },
	},

	armor = 60, mitigation = 1.44,
	defenses = {
		{ heals = { 90, 120 }, chance = 15, effect = "blue magic" },
	},
})
