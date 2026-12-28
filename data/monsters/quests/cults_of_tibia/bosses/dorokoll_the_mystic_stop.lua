monster("Dorokoll The Mystic Stop", {
	name = "Dorokoll The Mystic",
	description = "Dorokoll The Mystic",
	health = 15000, experience = 0, speed = 0,
	outfit = { look = 154, head = 115, body = 60, legs = 19, feet = 58, addons = 2 },
	events = { "HealthPillar" },

	retarget = { every = 4, chance = 20 },
	steady = 95,
	avoids = { "fire", "energy", "poison" },

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ice = 100, holy = 100, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 400 } },
		{ element = "mana drain", damage = { 0, 500 }, chance = 40, radius = 8, effect = "energy loss" },
	},

	armor = 35, defense = 50,
})
