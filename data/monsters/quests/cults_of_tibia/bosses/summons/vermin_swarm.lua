monster("Vermin Swarm", {
	health = 5000, experience = 0, speed = 75,
	outfit = { look = 349 },
	race = "undead",
	pushes_creatures = false,

	retarget = false,
	steady = 95,
	avoids = { "fire", "energy", "poison" },

	resists = { earth = 100, fire = -10 },

	attacks = {
		{ "melee", damage = { 0, 250 }, over_time = { condition = "poison", total = 16, every = 4 } },
		{ element = "death", damage = { 0, 400 }, chance = 15, range = 4, radius = 5, effect = "small clouds", aim = "target" },
	},

	armor = 30, defense = 30,
})
