monster("Mounted Thorn Knight", {
	description = "mounted Thorn Knight",
	health = 100000, experience = 15000, speed = 215,
	outfit = { look = 512, head = 80, body = 100, legs = 6, feet = 119, addons = 3, mount = 626 },

	retarget = false,
	events = { "ThornKnightDeath", "HealthForgotten" },

	says = { "I'm the hunter and you are my prey!" },

	resists = { energy = 50, earth = 100, ice = 40, death = -100 },
	absorbs = { death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 600, 1000 } },
		{ element = "life drain", damage = { 400, 700 }, chance = 12, length = 4, effect = "poff" },
		{ element = "mana drain", damage = { 1400, 1700 }, chance = 12, length = 9, effect = "biting plant" },
		{ element = "death", damage = { 400, 700 }, chance = 12, length = 9, effect = "death area" },
		{ element = "physical", damage = { 200, 250 }, chance = 20, radius = 10, effect = "blocked hit" },
	},

	armor = 60, defense = 60,
	defenses = {
		{ "thorn summon", chance = 20 },
		{ heals = { 1550, 2550 }, chance = 20, effect = "blue magic" },
		{ hastens = { by = 0.62, lasts = 4 }, every = 1, chance = 12, effect = "red magic" },
	},
})
