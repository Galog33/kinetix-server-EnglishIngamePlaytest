monster("Cheese Thief", {
	health = 1100, experience = 0, speed = 52,
	outfit = { look = 534, head = 101, legs = 101 },
	corpse = 17454,
	illusionable = true, shy = true,

	flees_below = 50, steady = 70,

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 100 } },
	},

	armor = 50, defense = 50,
	defenses = {
		{ heals = { 30, 60 }, chance = 10, effect = "blue magic" },
	},
})
