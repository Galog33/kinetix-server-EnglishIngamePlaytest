monster("Renegade Quara Mantassin", {
	health = 1200, experience = 1000, speed = 295,
	outfit = { look = 72 },
	corpse = 6064,
	light = { level = 2, color = 35 },
	pushes_creatures = false, prey = false,

	bestiary = {
		number = 1099, class = "aquatic", kills = { 50, 500, 1000 }, points = 25, stars = 3, occurrence = "rare",
		places = "Seacrest Grounds when Seacrest Serpents are not spawning.",
	},

	retarget = false,
	avoids = { "energy", "poison" },

	loot = {
		{ "mantassin tail", chance = 14.49 },
		{ "mind stone", chance = 10.37 },
		{ "shrimp", chance = 3.95, count = 3 },
		{ "small sapphire", chance = 3.54, count = 3 },
		{ 3049, chance = 3.29 }, -- stealth ring
		{ "ice rapier", chance = 2.06 },
		{ "blue crystal shard", chance = 1.89 },
		{ "strange helmet", chance = 1.32 },
		{ "two handed sword", chance = 0.82 },
		{ "fish fin", chance = 0.74 },
		{ "blue robe", chance = 0.66 },
		{ 3051, chance = 0.58 }, -- energy ring
	},

	resists = { energy = -25, earth = -10, fire = 100, drown = 100, ice = 100 },
	immune = { "paralysis" },

	attacks = {
		{ "melee", skill = 40, attack = 55, effect = "blood" },
	},

	armor = 16, defense = 15, mitigation = 0.7,
	defenses = {
		{ invisible = 10, chance = 20, effect = "blue magic" },
	},
})
