monster("Eshtaba The Conjurer Stop", {
	name = "Eshtaba The Conjurer",
	description = "Eshtaba The Conjurer",
	health = 15000, experience = 0, speed = 0,
	outfit = { look = 149, head = 95, body = 68, legs = 68, feet = 68, addons = 3 },
	events = { "HealthPillar" },

	retarget = { every = 4, chance = 20 },
	steady = 95,
	avoids = { "fire", "energy", "poison" },

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ice = 100, holy = 100, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 400 } },
	},

	armor = 35, defense = 50,

	summons = {
		most = 5,
		{ "Dread Minion", chance = 20, most = 1 },
		{ "Dread Minion", chance = 30, most = 1 },
		{ "Dread Minion", chance = 20, most = 1 },
		{ "Dread Minion", chance = 30, most = 1 },
		{ "Dread Minion", chance = 20, most = 1 },
	},
})
