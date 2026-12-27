monster("Chikhaton", {
	description = "Chikhaton",
	health = 20000, experience = 20000, speed = 110,
	outfit = { look = 361 },
	corpse = 11319,
	light = { level = 4, color = 5 },
	reward_boss = true,

	boss = { number = 647, rank = "nemesis" },

	retarget = { every = 5, chance = 30 },
	avoids = { "fire", "energy" },

	says = { "Vae Victis." },

	resists = { physical = 50, energy = -10, earth = 20, fire = 30 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1130 } },
		{ element = "physical", damage = { 0, 500 }, chance = 15, range = 7, missile = "large rock" },
	},

	armor = 35, defense = 35,
	defenses = {
		{ heals = { 550, 850 }, every = 4, chance = 15, effect = "blue magic" },
	},
})
