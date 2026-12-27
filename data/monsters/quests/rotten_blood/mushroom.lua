monster("Mushroom", {
	description = "a Mushroom",
	health = 10000, experience = 0, speed = 0,
	outfit = { look = 1773 },
	race = "undead",

	retarget = { every = 2.5, chance = 40 },
	steady = 98,

	immune = { "paralysis", "outfit", "invisibility", "bleeding" },

	attacks = {
		{ "melee", damage = { 0, 400 } },
		{ element = "life drain", damage = { 2500, 3000 }, every = 3, radius = 3, effect = "poison area" }, -- life drain bomb
	},

	defense = 65,
})
