monster("Kraknaknork's Demon", {
	description = "Kraknaknork's Demon",
	health = 120, experience = 0, speed = 200,
	outfit = { look = 12, head = 117, body = 58, legs = 117 },
	race = "fire",
	corpse = 6068,
	reward_boss = true,

	retarget = { every = 5, chance = 15 },
	steady = 85,

	shouts = { "STEP A BIT CLOSER, RIGHT THERE, HAHAHA!", "COME AND DIE!", "ROOKIE FOR BREAKFAST" },

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ["life drain"] = 100, ["mana drain"] = 100, drown = 100, ice = 100, holy = 100, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 499 } },
		{ element = "fire", damage = { 10, 40 }, every = 3, chance = 20, radius = 4, effect = "explosion hit", aim = "target" },
	},

	armor = 10, defense = 5,
})
