monster("Unpleasant Dream", {
	health = 50, experience = 0, speed = 125,
	outfit = { look = 349 },
	pushes_creatures = false,

	retarget = false,
	events = { "dreamCourtsDeath" },

	resists = { energy = 10, earth = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 10 }, over_time = { condition = "poison", total = 16, every = 4 } },
		{ element = "life drain", damage = { 0, 15 }, chance = 15, range = 1, effect = "red magic" },
	},

	armor = 5, defense = 5,
})
