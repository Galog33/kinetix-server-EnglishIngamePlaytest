monster("Corrupt Naga", {
	health = 5990, experience = 4380, speed = 182,
	outfit = { look = 1538, head = 86, body = 57, legs = 75, feet = 94, addons = 3 },
	corpse = 39217,

	prefers = { nearest = 100 },
	distance = 4,

	loot = {
		{ "platinum coin", chance = 52.8, count = { 5, 8 } },
		{ "corrupt naga scales", chance = 17.72, count = 4 },
		{ "violet crystal shard", chance = 17.7 },
	},

	resists = { energy = 10, fire = 25 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ element = "physical", damage = { 120, 340 } }, -- basic_attack
		{ element = "physical", damage = { 320, 430 }, every = 2.5, chance = 30, range = 3, effect = "yellow smoke" }, -- eruption_strike
		{ "nagadeathattack", damage = { 360, 415 }, every = 3, chance = 35 }, -- death_strike
		{ element = "life drain", damage = { 360, 386 }, every = 3.5, chance = 35, radius = 4, effect = "blood" }, -- great_blood_ball
	},

	defense = 110,
})
