monster("Frozen Minion", {
	health = 2200, experience = 230, speed = 100,
	outfit = { look = 53 },
	corpse = 5998,

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 10,

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 196 } },
		{ element = "ice", damage = { 150, 200 }, chance = 15, missile = "snowball" },
		{ "frozen minion wave", chance = 25 },
		{ "frozen minion beam", chance = 25 },
	},

	armor = 7, defense = 9, mitigation = 0.48,
	defenses = {
		{ "frozen minion heal", chance = 15 },
	},
})
