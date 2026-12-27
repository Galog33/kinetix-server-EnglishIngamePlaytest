monster("The Remorseless Corruptor", {
	description = "The Remorseless Corruptor",
	health = 290000, experience = 0, speed = 200,
	outfit = { look = 875, head = 77, body = 98, legs = 3, feet = 85, addons = 3 },
	race = "venom",
	reward_boss = true,

	retarget = { every = 2, chance = 25 },
	steady = 95,

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ice = 100, holy = 100, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 150, 500 } },
		{ element = "energy", damage = { 0, 500 }, chance = 25, length = 9, effect = "energy loss" },
		{ "remorseless wave", chance = 25 },
		{ element = "physical", damage = { 0, 500 }, chance = 25, radius = 7, effect = "hit area" },
		{ element = "physical", damage = { 0, 500 }, chance = 25, length = 9, effect = "stun" },
		{ element = "death", damage = { 0, 500 }, chance = 25, length = 9, effect = "death area" },
	},

	armor = 100, defense = 100,
})
