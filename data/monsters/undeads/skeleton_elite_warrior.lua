monster("Skeleton Elite Warrior", {
	health = 7800, experience = 5370, speed = 155,
	outfit = { look = 298 },
	race = "undead",
	corpse = 5972,
	pushes_creatures = false,

	bestiary = {
		number = 1674, class = "undead", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Deep Desert.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	avoids = { "fire", "energy" },

	loot = {
		{ "platinum coin", chance = 100, count = 15 },
		{ 3115, chance = 50 }, -- bone
		{ "soul orb", chance = 25.5, count = 5 },
		{ "white mushroom", chance = 24 },
		{ "pelvis bone", chance = 16.3, count = 3 },
		{ "unholy bone", chance = 9.13 },
		{ "knight axe", chance = 5.52 },
		{ "mammoth whopper", chance = 5.36 },
		{ "bone toothpick", chance = 5.2 },
		{ "skull helmet", chance = 3.4 },
		{ "brown mushroom", chance = 2.07 },
		{ 3264, chance = 1.91 }, -- sword
		{ "mace", chance = 1.75 },
		{ "ruthless axe", chance = 0.386 },
		{ "stone skin amulet", chance = 0.319 },
	},

	resists = { energy = -5, earth = 5, fire = -5, holy = -25, death = 100 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 100, 700 } },
		{ element = "life drain", damage = { 300, 480 }, chance = 15, range = 1, effect = "red magic" },
		{ element = "physical", damage = { 380, 520 }, every = 1.5, chance = 20, range = 7, effect = "death area", missile = "sudden death" },
	},

	armor = 75, defense = 15, mitigation = 3.45,
})
