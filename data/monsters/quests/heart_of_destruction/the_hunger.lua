monster("The Hunger", {
	description = "The Hunger",
	health = 250000, experience = 0, speed = 200,
	outfit = { look = 876, head = 77, body = 80, legs = 85, feet = 94 },
	race = "venom",
	reward_boss = true,

	retarget = { every = 2, chance = 25 },
	events = { "HeartMinionDeath" },

	resists = { physical = 10, energy = 10, fire = -10, death = 40 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 962 } },
		{ "practise fire wave", damage = { 600, 900 }, chance = 20 },
		{ element = "life drain", damage = 0, chance = 20, radius = 8, effect = "red magic" },
		{ element = "physical", damage = { 700, 1100 }, chance = 20, length = 10, effect = "explosion hit" },
		{ element = "life drain", damage = { 200, 400 }, chance = 20, length = 10, effect = "red magic" },
		{ "anomaly break", chance = 40 },
		{ "hunger summon", chance = 20 },
	},

	armor = 100, defense = 100,
	defenses = {
		{ heals = { 0, 191 }, chance = 20, effect = "green magic" },
	},
})
