-- ASSUMED(15.40): how it attacks, its speed, armor, like the Magma Bubble.
monster("The Mega Magmaoid", {
	description = "The Mega Magmaoid",
	health = 104000, experience = 80000, speed = 0,
	outfit = { look = 1413 },
	race = "undead",
	corpse = 36847,
	prey = false, reward_boss = true,

	boss = { number = 2060, rank = "archfoe" },

	resists = { energy = 10, earth = 100, fire = -100, death = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 900 } },
		{ element = "fire", damage = { 500, 1100 }, chance = 18, range = 7, radius = 3, effect = "fire area", missile = "fire", aim = "target" },
		{ element = "fire", damage = { 500, 1000 }, chance = 14, length = 6, spread = 3, effect = "fire area" },
	},

	armor = 20, defense = 20, mitigation = 3.19,
})
