monster("Frost Servant", {
	health = 385, experience = 0, speed = 47,
	outfit = { look = 261 },
	race = "undead",
	corpse = 7282,
	pushes_creatures = false,

	retarget = { every = 2, chance = 5 },
	prefers = { nearest = 100 },
	avoids = { "energy" },

	says = { "Chrrr.", "Crrrrk.", "Gnarr." },

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 140, attack = 40 },
	},

	armor = 25, defense = 25, mitigation = 1.12,
	defenses = {
		{ "hirintror summon", chance = 18 },
	},
})
