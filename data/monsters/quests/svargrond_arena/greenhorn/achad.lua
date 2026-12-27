monster("Achad", {
	description = "Achad",
	health = 185, experience = 70, speed = 88,
	outfit = { look = 146, head = 95, body = 93, legs = 38, feet = 59, addons = 3 },
	corpse = 7349,
	pushes_creatures = false,

	retarget = false,
	flees_below = 55, steady = 95,
	avoids = { "fire", "energy", "poison" },

	says = { "You won't pass me.", "I have travelled far to fight here." },

	resists = { earth = 20, fire = 10 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 80 } },
	},

	armor = 10, defense = 19,
})
