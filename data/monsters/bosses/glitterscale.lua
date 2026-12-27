monster("Glitterscale", {
	description = "Glitterscale",
	health = 1000, experience = 700, speed = 90,
	outfit = { look = 34 },
	corpse = 11589,
	reward_boss = true,

	boss = { number = 670, rank = "bane" },

	retarget = { every = 2, chance = 10 },
	flees_below = 300,

	resists = { energy = 20, earth = 80, fire = 100, ice = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 50, attack = 40 },
		{ element = "fire", damage = { 90, 180 }, chance = 8, length = 8, spread = 3, effect = "fire area" },
		{ element = "fire", damage = { 70, 120 }, chance = 12, range = 7, radius = 4, effect = "fire area", missile = "fire", aim = "target" },
	},

	armor = 25, defense = 18,
})
