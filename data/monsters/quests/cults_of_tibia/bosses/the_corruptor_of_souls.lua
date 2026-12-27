monster("The Corruptor of Souls", {
	description = "The Corruptor Of Souls",
	health = 290000, experience = 112000, speed = 225,
	outfit = { look = 875, head = 5, body = 5, legs = 5, feet = 5, addons = 3 },
	race = "venom",
	reward_boss = true,

	retarget = { every = 2, chance = 25 },
	steady = 95,
	events = { "CultsOfTibiaBossDeath" },

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ice = 100, holy = 100, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 150, 500 } },
		{ element = "death", damage = { 0, 500 }, chance = 25, length = 9, spread = 7, effect = "small clouds" },
		{ "remorseless wave", chance = 25 },
		{ element = "physical", damage = { 0, 500 }, chance = 25, radius = 7, effect = "hit area" },
		{ element = "physical", damage = { 0, 500 }, chance = 25, length = 9, effect = "stun" },
		{ element = "death", damage = { 0, 500 }, chance = 25, length = 9, effect = "death area" },
	},

	armor = 100, defense = 100,
})
