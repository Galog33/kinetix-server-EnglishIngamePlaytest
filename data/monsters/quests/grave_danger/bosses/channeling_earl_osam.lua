-- Earl Osam while he channels: nothing hurts him and he does not move.
monster("Channeling Earl Osam", {
	description = "Earl Osam",
	health = 300000, experience = 55000, speed = 0,
	outfit = { look = 1223, head = 113, legs = 79, feet = 95 },
	race = "venom",
	corpse = 31599,

	prefers = { nearest = 100 },
	immune = { "paralysis", "invisibility" },

	says = { "NEW POWER SHALL BE MINE!" },

	attacks = {
		{ "melee", damage = { 0, 1000 }, effect = "blood" },
		{ element = "earth", damage = { 500, 834 }, every = 3.5, chance = 37, length = 7, spread = 2, effect = "poison area" },
		{ "poison chain", damage = { 222, 388 }, every = 2.5, chance = 25, range = 3 },
		-- ASSUMED(15.40): what the beam does.
		{ element = "earth", damage = { 400, 1000 }, chance = 15, length = 9, effect = "stones" },
	},

	armor = 78, defense = 25,
	defenses = {
		{ heals = { 228, 927 }, chance = 35, effect = "green magic" },
	},
})
