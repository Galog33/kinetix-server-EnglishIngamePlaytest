monster("Deepling Tyrant", {
	health = 4500, experience = 4200, speed = 155,
	outfit = { look = 442 },
	corpse = 13751,
	prey = false,

	bestiary = {
		number = 861, class = "aquatic", kills = { 100, 1000, 2500 }, points = 50, stars = 4, occurrence = "rare",
		places = "Fiehonja.",
	},

	flees_below = 20, steady = 70,
	avoids = { "energy", "poison" },
	side = "deepling", fights = { "player", "deathling" },

	shouts = { "QJELL NETA NA!!" },

	loot = {
		{ "gold coin", count = 100 },
		{ "gold coin", count = 100 },
		{ "platinum coin", chance = 70, count = 4 },
		{ "deepling breaktime snack", chance = 35.52 },
		{ "great mana potion", chance = 32.64, count = 3 },
		{ "great health potion", chance = 33.43, count = 3 },
		{ "deepling claw", chance = 29.96 },
		{ "eye of a deepling", chance = 29.61 },
		{ "deepling guard belt buckle", chance = 23.7 },
		{ "small sapphire", chance = 9.41, count = 5 },
		{ "heavy trident", chance = 3.53 },
		{ "deepling squelcher", chance = 1.44 },
		{ "guardian axe", chance = 1.34 },
		{ "ornate crossbow", chance = 1.19 },
		{ "deepling backpack", chance = 0.41 },
		{ "foxtail", chance = 0.03 },
	},

	resists = { energy = -10, earth = -10, fire = 100, ice = 100, death = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 501 }, effect = "blood" },
		{ element = "physical", damage = { 0, 375 }, chance = 20, range = 7, missile = "whirling sword" },
		{ element = "drown", damage = { 180, 215 }, chance = 15, range = 7, effect = "energy loss", missile = "spear" },
	},

	armor = 54, defense = 45, mitigation = 1.65,
	defenses = {
		{ heals = { 200, 400 }, chance = 15, effect = "blue magic" },
	},
})
