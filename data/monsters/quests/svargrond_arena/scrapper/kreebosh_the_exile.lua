monster("Kreebosh the Exile", {
	description = "Kreebosh the Exile",
	health = 705, experience = 350, speed = 135,
	outfit = { look = 103 },
	corpse = 7349,
	pushes_creatures = false,

	retarget = false,
	steady = 95,
	avoids = { "fire", "energy", "poison" },

	says = { "I bet you wish you weren't here." },

	resists = { energy = 55, death = -1 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 100 } },
		{ element = "fire", damage = { 0, 120 }, every = 6, chance = 80, radius = 3, effect = "energy hit" },
		{ slows = { by = 0.45, lasts = 20 }, every = 3.5, chance = 35, range = 5, radius = 1, effect = "red magic", aim = "target" },
		{ element = "physical", damage = { 20, 100 }, every = 6, chance = 40, range = 5, radius = 1, effect = "death area", missile = "sudden death", aim = "target" },
		{ element = "energy", damage = { 40, 200 }, every = 5, chance = 20, range = 5, radius = 1, effect = "fire area", missile = "energy", aim = "target" },
		{ drunk = 30, every = 1, chance = 20, range = 5, radius = 1, aim = "target" },
		{ becomes = { monster = "Rat", lasts = 60 }, chance = 50, range = 5, radius = 1, effect = "green magic", aim = "target" },
	},

	armor = 30, defense = 40,

	summons = {
		most = 2,
		{ "Green Djinn", every = 5, chance = 20 },
	},
})
