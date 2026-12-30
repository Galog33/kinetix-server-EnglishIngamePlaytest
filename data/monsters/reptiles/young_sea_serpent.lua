monster("Young Sea Serpent", {
	health = 1050, experience = 1000, speed = 240,
	outfit = { look = 317 },
	corpse = 8965,

	bestiary = {
		number = 439, class = "reptile", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Sea Serpent Area.",
	},

	prefers = { nearest = 100 },
	flees_below = 400, steady = 85,

	shouts = { "HISSSS", "CHHHRRRR" },

	loot = {
		{ "gold coin", chance = 50, count = 100 },
		{ "gold coin", chance = 48, count = 74 },
		{ "morning star", chance = 40 },
		{ "battle axe", chance = 8 },
		{ 8894, chance = 7.94 }, -- heavily rusted armor
		{ "battle hammer", chance = 5 },
		{ "strong health potion", chance = 5 },
		{ "sea serpent scale", chance = 5 },
		{ "strong mana potion", chance = 4 },
		{ "small sapphire", chance = 1.9, count = 2 },
		{ 3049, chance = 1 }, -- stealth ring
		{ 8895, chance = 0.842 }, -- rusted armor
		{ "life crystal", chance = 0.3 },
	},

	resists = { physical = -20, energy = -10, earth = -5, fire = 30, drown = 100, ice = 100, death = -15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 200 } },
		{ element = "earth", damage = { 10, 250 }, chance = 10, length = 7, spread = 2, effect = "small plants" },
		{ element = "ice", damage = { 80, 250 }, chance = 10, length = 7, spread = 2, effect = "ice attack" },
		{ "young sea serpent drown", chance = 15, range = 5 },
	},

	armor = 20, defense = 30, mitigation = 1.22,
	defenses = {
		{ heals = { 25, 175 }, chance = 30, effect = "blue magic" },
		{ hastens = { by = 0.4, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
