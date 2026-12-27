monster("Shard of Magnor", {
	description = "a shard of Magnor",
	health = 20000, experience = 0, speed = 125,
	outfit = { look = 1221, head = 19, body = 76, legs = 114, feet = 76, addons = 3 },
	race = "venom",

	prefers = { nearest = 100 },
	events = { "shard_death" },

	resists = { earth = 100, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 200, 600 } },
		{ element = "mana drain", damage = { 400, 1000 }, chance = 50, length = 7, effect = "stones" },
		{ element = "physical", damage = { 400, 1000 }, chance = 70, length = 7, effect = "poison area" },
		{ element = "energy", damage = { 400, 650 }, chance = 0, radius = 3, effect = "green spark", aim = "target" },
	},

	armor = 78, defense = 25,
	defenses = {
		{ heals = { 150, 350 }, chance = 14, effect = "blue magic" },
	},
})
