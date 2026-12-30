monster("Unchained Fire", {
	health = 30000, experience = 0, speed = 238,
	outfit = { look = 242 },
	race = "fire",
	light = { level = 5, color = 206 },

	prefers = { nearest = 80, random = 20 },

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 750, 1700 } },
		{ "unchained fire beam", damage = { 1000, 1750 }, every = 3.1, chance = 38 },
		{ "unchained fire explosion", damage = { 900, 1400 }, every = 5.1, chance = 35 },
	},

	armor = 30, defense = 30, mitigation = 2.55,
})
