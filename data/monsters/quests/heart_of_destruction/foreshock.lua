monster("Foreshock", {
	description = "Foreshock",
	health = 105000, experience = 20000, speed = 190,
	outfit = { look = 875 },
	race = "venom",
	reward_boss = true,

	retarget = { every = 3, chance = 20 },
	events = { "ShocksDeath", "ForeshockTransform" },

	resists = { energy = -20, earth = 100, fire = 100, ice = -20, holy = 100, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 400, 1000 } },
		{ element = "energy", damage = { 350, 800 }, chance = 25, length = 10, effect = "energy loss" },
		{ element = "physical", damage = { 400, 1000 }, chance = 20, radius = 8, effect = "hit area" },
		{ element = "physical", damage = { 350, 600 }, chance = 25, length = 10, effect = "blocked hit" },
		{ element = "holy", damage = { 350, 800 }, chance = 25, radius = 4, effect = "holy", aim = "target" },
		{ element = "physical", damage = { 150, 300 }, chance = 25, length = 2, effect = "hit area" },
		{ "anomaly break", chance = 40 },
	},

	armor = 100, defense = 100,
	defenses = {
		{ heals = { 300, 600 }, chance = 15, effect = "blue magic" },
	},
})
