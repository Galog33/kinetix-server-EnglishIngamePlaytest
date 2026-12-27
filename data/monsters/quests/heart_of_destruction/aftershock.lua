monster("Aftershock", {
	description = "Aftershock",
	health = 105000, experience = 20000, speed = 190,
	outfit = { look = 875, head = 114, body = 114, legs = 19, feet = 57 },
	race = "venom",
	reward_boss = true,

	retarget = { every = 3, chance = 20 },
	events = { "ShocksDeath", "AftershockTransform" },

	resists = { physical = 100, energy = 100, fire = 100, ice = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 800 } },
		{ element = "energy", damage = { 350, 900 }, chance = 20, length = 10, effect = "big clouds" },
		{ element = "death", damage = { 250, 500 }, chance = 20, radius = 4, effect = "small clouds", aim = "target" },
		{ element = "physical", damage = { 250, 750 }, chance = 20, radius = 8, effect = "blocked hit" },
		{ element = "life drain", damage = { 150, 400 }, chance = 15, radius = 5, effect = "blue magic", aim = "target" },
		{ element = "energy", damage = { 350, 600 }, chance = 25, radius = 4, effect = "energy hit", missile = "energy", aim = "target" },
		{ "aftershock wave", damage = { 100, 900 }, chance = 15 },
		{ "anomaly break", chance = 40 },
	},

	armor = 100, defense = 100,
	defenses = {
		{ heals = { 300, 600 }, chance = 15, effect = "blue magic" },
	},
})
