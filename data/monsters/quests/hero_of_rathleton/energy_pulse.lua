monster("Energy Pulse", {
	description = " an energy pulse",
	health = 5000, experience = 0, speed = 0,
	outfit = { look = 294 },
	race = "undead",
	corpse = 9591,
	pushes_creatures = false,

	retarget = false,
	prefers = { nearest = 100 },

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "energy pulse explosion", damage = { 5000, 6000 }, every = 1 },
	},

	armor = 10, defense = 5,
})
