monster("An Observer Eye", {
	description = "an observer eye",
	health = 30000, experience = 0, speed = 0,
	outfit = { look = 925 },
	corpse = 5995,
	reward_boss = true,

	retarget = { every = 4, chance = 20 },
	prefers = { nearest = 100 },
	steady = 70,

	loot = {
		{ "lightsphere", chance = 99.99 },
	},

	resists = { earth = -10, fire = 50, death = 50 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ element = "energy", damage = { 3000, 5000 }, chance = 4, range = 3, missile = "energy" },
	},

	armor = 55, defense = 55,
})
