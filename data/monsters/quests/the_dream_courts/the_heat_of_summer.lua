monster("The Heat of Summer", {
	health = 280, experience = 0, speed = 100,
	outfit = { look = 49 },
	race = "fire",
	corpse = 8136,
	pushes_creatures = false,

	resists = { fire = 100 },
	absorbs = { fire = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 100 } },
		{ element = "fire", damage = { 45, 160 }, chance = 20, range = 7, radius = 2, effect = "fire area", missile = "fire", aim = "target" },
		{ leaves = "fire field", chance = 25, range = 7, radius = 1, missile = "fire", aim = "target" },
	},

	armor = 15, defense = 15,
})
