monster("The Rage", {
	description = "The Rage",
	health = 250000, experience = 0, speed = 200,
	outfit = { look = 876, head = 85, body = 114, legs = 19 },
	race = "venom",
	reward_boss = true,

	retarget = { every = 2, chance = 25 },
	events = { "HeartMinionDeath" },

	resists = { physical = 10, fire = 15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 740 } },
		{ "big death wave", damage = { 600, 900 }, chance = 20 },
		{ element = "life drain", damage = { 200, 400 }, chance = 20, length = 10, effect = "red magic" },
		{ element = "death", damage = { 300, 600 }, chance = 20, radius = 4, effect = "small clouds", aim = "target" },
		{ "big explosion wave", damage = { 600, 900 }, chance = 20 },
		{ element = "life drain", damage = 0, chance = 20, radius = 8, effect = "red magic" },
		{ element = "physical", damage = { 200, 600 }, chance = 20, length = 10, effect = "yellow rings" },
		{ "anomaly break", chance = 40 },
		{ "rage summon", chance = 20 },
	},

	armor = 100, defense = 100,
})
