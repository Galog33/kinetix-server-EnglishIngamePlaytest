monster("Renegade Quara Constrictor", {
	health = 1500, experience = 1250, speed = 190,
	outfit = { look = 46 },
	corpse = 6065,
	light = { level = 2, color = 35 },
	illusionable = true, pushes_creatures = false, prey = false,

	bestiary = {
		number = 1097, class = "aquatic", kills = { 50, 500, 1000 }, points = 25, stars = 3, occurrence = "rare",
		places = "Seacrest Grounds when Seacrest Serpents are not spawning.",
	},

	retarget = false,
	flees_below = 20,
	avoids = { "energy", "poison" },

	loot = {
		{ "platinum coin", chance = 79.28, count = 3 },
		{ "quara tentacle", chance = 15.24 },
		{ "mind stone", chance = 6.88 },
		{ 3098, chance = 5.58 }, -- ring of healing
		{ "great mana potion", chance = 5.39, count = 5 },
		{ "shrimp", chance = 5.3, count = 4 },
		{ "small amethyst", chance = 5.2, count = 2 },
		{ "small ruby", chance = 4.65, count = 2 },
		{ "assassin star", chance = 4.46, count = 7 },
		{ "vortex bolt", chance = 3.72, count = 10 },
		{ "violet crystal shard", chance = 1.21 },
		{ "northwind rod", chance = 0.74 },
		{ "fish fin", chance = 0.37 },
		{ "piggy bank", chance = 0.19 },
	},

	resists = { energy = -25, earth = -10, fire = 100, drown = 100, ice = 100 },
	immune = { "paralysis" },

	attacks = {
		{ "melee", skill = 60, attack = 40, effect = "blood" },
		{ "quara constrictor freeze", chance = 10 },
		{ "quara constrictor electrify", chance = 10, range = 1 },
	},

	armor = 35, defense = 20, mitigation = 1.04,
	defenses = {
		{ heals = { 150, 300 }, every = 3, chance = 35, effect = "blue magic" },
	},
})
