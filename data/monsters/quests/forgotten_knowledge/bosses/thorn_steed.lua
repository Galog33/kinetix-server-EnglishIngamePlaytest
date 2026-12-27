monster("Thorn Steed", {
	health = 20000, experience = 0, speed = 175,
	outfit = { look = 626 },
	race = "undead",
	reward_boss = true,

	retarget = false,
	flees_below = 15,

	resists = { energy = 50, earth = 100, ice = 40, death = -100 },
	absorbs = { death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 100, attack = 250 },
	},

	armor = 10, defense = 10,
})
