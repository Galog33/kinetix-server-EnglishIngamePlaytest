monster("Lesser Swarmer", {
	health = 230, experience = 0, speed = 90,
	outfit = { look = 460 },
	race = "venom",
	corpse = 13973,
	illusionable = true, pushes_creatures = false,

	retarget = false,
	prefers = { nearest = 100 },
	steady = 95,

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 77 }, over_time = { condition = "poison", total = 60, every = 4 } },
		{ element = "life drain", damage = { 15, 70 }, chance = 15, range = 5, effect = "red magic" },
	},

	armor = 5, defense = 5,
})
