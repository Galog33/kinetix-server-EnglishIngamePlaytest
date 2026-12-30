monster("The Primal Menace", {
	description = "The Primal Menace",
	health = 400000, experience = 0, speed = 180,
	outfit = { look = 1566 },
	corpse = 39530,
	reward_boss = true,

	retarget = { every = 2, chance = 10 },
	prefers = {},
	steady = 95,

	resists = { energy = -5, earth = 100, fire = 5, ice = 50, holy = 40 },
	immune = { "paralysis", "invisibility", "drunkenness" },

	attacks = {
		{ "melee", damage = { 0, 763 } },
		{ element = "earth", damage = { 1500, 2200 }, every = 4, chance = 25, length = 10, spread = 3, effect = "biting plant" },
		{ element = "fire", damage = { 700, 1000 }, every = 2.5, chance = 35, length = 10, spread = 3, effect = "burning" },
		{ "big death wave", damage = { 250, 300 }, every = 3.5, chance = 25 },
		{ element = "energy", damage = { 1200, 1300 }, every = 5, chance = 25, range = 4, effect = "energy hit" },
		{ element = "earth", damage = { 600, 1800 }, every = 2.7, chance = 35, range = 4, effect = "red fireworks", missile = "poison" },
	},

	armor = 100, defense = 80, mitigation = 5.93,
})
