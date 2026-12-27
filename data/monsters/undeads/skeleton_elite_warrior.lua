monster("Skeleton Elite Warrior", {
	health = 7800, experience = 4800, speed = 155,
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
		{ "platinum coin", chance = 43.5, count = 15 },
		{ 3115, chance = 50 }, -- bone
		{ "white mushroom", chance = 24, count = 3 },
		{ "soul orb", chance = 43.5, count = 5 },
		{ "knight axe", chance = 3.25 },
		{ "pelvis bone", chance = 2.63, count = 10 },
		{ "unholy bone", chance = 2.63, count = 5 },
		{ "skull helmet", chance = 0.35 },
		{ "ruthless axe", chance = 0.15 },
	},

	resists = { energy = -5, earth = 5, fire = -5, holy = -25, death = 100 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 100, 700 } },
		{ element = "life drain", damage = { 300, 480 }, chance = 15, range = 1, effect = "red magic" },
		{ element = "physical", damage = { 380, 520 }, every = 1.5, chance = 20, range = 7, effect = "death area", missile = "sudden death" },
	},

	armor = 75, defense = 15, mitigation = 2.16,
})
