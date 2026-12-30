monster("Sea Serpent", {
	health = 1950, experience = 2300, speed = 240,
	outfit = { look = 275 },
	corpse = 949,

	bestiary = {
		number = 438, class = "reptile", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Sea Serpent Area and Seacrest Grounds.",
	},

	prefers = { nearest = 100 },
	steady = 70,

	shouts = { "CHHHRRRR", "HISSSS" },

	loot = {
		{ "dragon ham", chance = 60, count = 2 },
		{ "gold coin", chance = 38, count = 100 },
		{ "gold coin", chance = 30, count = 100 },
		{ "gold coin", chance = 30, count = 36 },
		{ "platinum coin", chance = 25, count = 3 },
		{ "sea serpent scale", chance = 10.2 },
		{ "plate legs", chance = 7.15 },
		{ "small sapphire", chance = 5.6, count = 3 },
		{ "strong health potion", chance = 5.5 },
		{ "serpent sword", chance = 4.2 },
		{ "strong mana potion", chance = 3.85 },
		{ "spirit cloak", chance = 2.9 },
		{ 3098, chance = 1.1 }, -- ring of healing
		{ "northwind rod", chance = 0.93 },
		{ "great mana potion", chance = 0.92 },
		{ "glacier amulet", chance = 0.88 },
		{ "glacier kilt", chance = 0.43 },
		{ 3049, chance = 0.4 }, -- stealth ring
		{ "focus cape", chance = 0.37 },
		{ "leviathan's amulet", chance = 0.113 },
		{ "crystalline armor", chance = 0.09 },
	},

	resists = { physical = -10, energy = -5, fire = 30, drown = 100, ice = 100, death = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 250 } },
		{ element = "earth", damage = { 60, 300 }, chance = 15, length = 7, spread = 2, effect = "small plants" },
		{ element = "ice", damage = { 101, 300 }, chance = 15, length = 7, spread = 2, effect = "ice attack" },
		{ "sea serpent drown", chance = 15, range = 5 },
	},

	armor = 25, defense = 45, mitigation = 1.65,
	defenses = {
		{ heals = { 70, 273 }, chance = 30, effect = "blue magic" },
		{ hastens = { by = 0.4, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
