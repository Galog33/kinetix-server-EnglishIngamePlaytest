monster("Crypt Warrior", {
	health = 7800, experience = 6050, speed = 155,
	outfit = { look = 298 },
	race = "undead",
	corpse = 5972,
	pushes_creatures = false,

	bestiary = {
		number = 1995, class = "undead", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Bounac.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	avoids = { "fire", "energy" },

	loot = {
		{ "platinum coin", chance = 43.5, count = 15 },
		{ 3115, chance = 50 }, -- bone
		{ "white mushroom", chance = 24, count = 3 },
		{ "soul orb", chance = 43.5, count = 5 },
		{ 3264, chance = 2.63 }, -- sword
		{ "pelvis bone", chance = 2.63, count = 10 },
		{ "unholy bone", chance = 2.63, count = 5 },
		{ "ruthless axe", chance = 0.15 },
	},

	resists = { energy = -5, earth = 5, fire = -5, holy = -25, death = 100 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 100, 700 } },
		{ element = "life drain", damage = { 300, 480 }, chance = 15, range = 1, effect = "red magic" },
		{ element = "physical", damage = { 380, 520 }, every = 1.5, chance = 20, range = 7, effect = "death area", missile = "sudden death" },
	},

	armor = 70, defense = 15, mitigation = 2.02,
})
