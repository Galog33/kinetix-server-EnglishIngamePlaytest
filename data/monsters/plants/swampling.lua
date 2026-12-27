monster("Swampling", {
	health = 80, experience = 45, speed = 95,
	outfit = { look = 535 },
	race = "venom",
	corpse = 17622,
	illusionable = true,

	bestiary = {
		number = 919, class = "plant", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Venore swamp area, Venore Salamander Cave, Tiquanda Laboratory.",
	},

	retarget = false,
	avoids = { "fire", "energy", "poison" },

	says = { "Gnark!" },

	loot = {
		{ 3003, chance = 5.08 }, -- rope
		{ "gold coin", chance = 84.9, count = 12 },
		{ "white mushroom", chance = 10.22, count = 5 },
		{ "swampling club", chance = 7.41 },
		{ "swampling moss", chance = 19.9 },
		{ "piece of swampling wood", chance = 14.87 },
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 80 } },
		{ element = "earth", damage = { 2, 15 }, chance = 15, range = 7, missile = "poison" },
		{ slows = { by = 0.3, lasts = 5 }, chance = 15, length = 3, spread = 2, effect = "water splash" },
	},

	armor = 4, defense = 10, mitigation = 0.25,
})
