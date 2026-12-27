monster("Darakan the Executioner", {
	description = "Darakan the Executioner",
	health = 3480, experience = 1600, speed = 102,
	outfit = { look = 255, head = 78, body = 95, legs = 95, feet = 95 },
	corpse = 7349,
	pushes_creatures = false,

	retarget = false,
	steady = 95,
	avoids = { "fire", "energy", "poison" },

	says = { "I AM your father!", "To be the man you have to beat the man!" },
	shouts = { "FIGHT LIKE A BARBARIAN!", "VICTORY IS MINE!" },

	resists = { fire = -1, ice = 1 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 210 } },
		{ element = "physical", damage = { 72, 130 }, every = 1, missile = "spear" },
	},

	armor = 30, defense = 31,
	defenses = {
		{ heals = { 20, 50 }, every = 6, chance = 65, effect = "blue magic" },
	},
})
