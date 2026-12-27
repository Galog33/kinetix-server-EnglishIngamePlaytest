monster("Black Cobra", {
	health = 10000, experience = 0, speed = 75,
	outfit = { look = 81 },
	illusionable = true, pushes_items = false,

	prefers = { nearest = 100 },

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 150 }, over_time = { condition = "poison", total = 200, every = 4 } },
		-- poison
		{ over_time = { condition = "poison", total = { 20, 40 }, every = 2 }, chance = 15, range = 7, missile = "poison" },
	},

	armor = 74, defense = 74,
})
