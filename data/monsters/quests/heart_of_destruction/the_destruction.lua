monster("The Destruction", {
	description = "The Destruction",
	health = 250000, experience = 0, speed = 200,
	outfit = { look = 876, head = 78, body = 80, legs = 77, feet = 19 },
	race = "venom",
	reward_boss = true,

	retarget = { every = 2, chance = 25 },
	events = { "HeartMinionDeath" },

	resists = { physical = 10, energy = -10, fire = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1393 } },
		{ element = "energy", damage = { 300, 600 }, chance = 20, radius = 4, effect = "yellow energy", missile = "energy", aim = "target" },
		{ element = "physical", damage = { 400, 800 }, chance = 20, radius = 4, effect = "explosion", missile = "energy ball", aim = "target" },
		{ element = "life drain", damage = { 200, 400 }, chance = 20, length = 10, effect = "red magic" },
		{ element = "life drain", damage = 0, chance = 20, radius = 8, effect = "red magic" },
		{ element = "physical", damage = { 500, 900 }, chance = 20, length = 10, effect = "blocked hit" },
		{ element = "physical", damage = { 500, 900 }, chance = 20, length = 10, effect = "explosion hit" },
		{ "anomaly break", chance = 40 },
		{ "destruction summon", chance = 20 },
	},

	armor = 100, defense = 100,
	defenses = {
		{ heals = { 0, 546 }, chance = 20, effect = "green magic" },
	},
})
