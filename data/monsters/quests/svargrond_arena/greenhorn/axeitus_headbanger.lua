monster("Axeitus Headbanger", {
	description = "Axeitus Headbanger",
	health = 365, experience = 140, speed = 80,
	outfit = { look = 71 },
	corpse = 7349,
	pushes_creatures = false,

	retarget = false,
	steady = 95,
	avoids = { "fire", "energy", "poison" },

	says = { "Hicks!", "Stand still! Both of you! hicks", "This victory will earn me a casket of beer." },

	resists = { fire = -5 },
	immune = { "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 80 } },
		{ element = "physical", damage = { 0, 50 }, every = 1, chance = 80, range = 5, radius = 1, missile = "small stone", aim = "target" },
	},

	armor = 18,
})
