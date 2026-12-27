monster("Ember Beast", {
	health = 4000, experience = 0, speed = 110,
	outfit = { look = 498 },
	race = "undead",

	steady = 70,

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 400 } },
		{ "emberbeastarea", damage = { 200, 450 }, every = 1, chance = 20 },
		{ "emberbeasthur", damage = { 200, 450 }, chance = 10 },
	},

	armor = 10, defense = 5,
})
