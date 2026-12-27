monster("Renegade Quara Predator", {
	health = 3250, experience = 2700, speed = 225,
	outfit = { look = 20 },
	corpse = 6067,
	light = { level = 2, color = 35 },
	illusionable = true, pushes_creatures = false, prey = false,

	bestiary = {
		number = 1101, class = "aquatic", kills = { 50, 500, 1000 }, points = 25, stars = 3, occurrence = "rare",
		places = "Seacrest Grounds when Seacrest Serpents are not spawning.",
	},

	retarget = false,
	avoids = { "energy", "poison" },

	loot = {
		{ "platinum coin", chance = 80, count = 4 },
		{ "quara bone", chance = 10 },
		{ "royal spear", chance = 8, count = 7 },
		{ "great health potion", chance = 6.68, count = 2 },
		{ "mind stone", chance = 6.44 },
		{ "assassin star", chance = 5.233, count = 10 },
		{ "shrimp", chance = 4.51, count = 5 },
		{ "small diamond", chance = 3.14, count = 3 },
		{ "fish fin", chance = 2.101 },
		{ "blue crystal shard", chance = 1.29 },
		{ "relic sword", chance = 1.051 },
		{ "skull helmet", chance = 0.56 },
		{ "glacier robe", chance = 0.4 },
		{ "abyss hammer", chance = 0.32 },
		{ "frozen plate", chance = 0.16 },
		{ "giant shrimp", chance = 0.08 },
	},

	resists = { energy = -25, earth = -10, fire = 100, drown = 100, ice = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 100, attack = 82, effect = "blood" },
	},

	armor = 40, defense = 45, mitigation = 1.46,
	defenses = {
		{ hastens = { by = 0.03, lasts = 5 }, chance = 15, effect = "green magic" },
		{ heals = { 50, 100 }, chance = 10, effect = "blue magic" },
	},
})
