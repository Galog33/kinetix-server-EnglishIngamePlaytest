monster("The Armored Voidborn", {
	description = "The Armored Voidborn",
	health = 60000, experience = 0, speed = 125,
	outfit = { look = 987 },
	events = { "MachineDeath" },
	reward_boss = true, pushes_creatures = false,

	boss = { number = 1406, rank = "archfoe" },

	retarget = { every = 5, chance = 50 },
	steady = 95,

	shouts = { "CHHRRR!" },

	resists = { physical = 97, energy = 97, earth = 97, fire = 97, drown = -100, ice = 97, holy = 97, death = 97 },
	reflects = { physical = 100, energy = 100, earth = 100, fire = 100, ["life drain"] = 100, ["mana drain"] = 100, drown = 100, ice = 100, holy = 100, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 550 } },
		{ element = "death", damage = { 0, 400 }, chance = 20, length = 7, spread = 5, effect = "small clouds" },
		{ element = "energy", damage = { 250, 440 }, chance = 30, radius = 5, effect = "energy hit" },
	},

	armor = 50, defense = 50,
})
