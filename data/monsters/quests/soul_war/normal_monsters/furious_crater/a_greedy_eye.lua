monster("A Greedy Eye", {
	description = "a greedy eye",
	health = 30000, experience = 0, speed = 0,
	outfit = { look = 925 },
	corpse = 5995,

	retarget = { every = 4, chance = 20 },
	prefers = { nearest = 100 },
	steady = 70,

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ["life drain"] = 100, ["mana drain"] = 100, drown = 100, ice = 100, holy = 100, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "greedy eye beam", damage = 1000 },
	},

	armor = 55, defense = 55,
})
