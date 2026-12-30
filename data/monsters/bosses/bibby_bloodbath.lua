monster("Bibby Bloodbath", {
	description = "Bibby Bloodbath",
	health = 1200, experience = 1500, speed = 120,
	outfit = { look = 2 },
	corpse = 6008,
	reward_boss = true,

	boss = { number = 900, rank = "archfoe" },

	avoids = { "energy", "poison" },

	says = { "Don't run, you'll just lose precious fat.", "Hex hex!" },

	loot = {
		{ "gold coin", count = 100 },
		{ "platinum coin", count = 10 },
		{ "orcish axe", chance = 32.91 },
		{ "two handed sword", chance = 24.68 },
		{ "throwing star", chance = 19.6, count = 18 },
		{ "mana potion", chance = 15.2, count = 3 },
		{ "dark armor", chance = 14 },
		{ "health potion", chance = 12, count = 3 },
		{ 3578, chance = 10.3 }, -- fish
		{ "meat", chance = 10.3 },
		{ "plate legs", chance = 8.1 },
		{ 3049, chance = 6.96 }, -- stealth ring
		{ "giant sword", chance = 3.16 },
		{ "crusader helmet", chance = 1.9 },
		{ "butcher's axe", chance = 1.27 },
		{ 7395, chance = 1.27 }, -- orc trophy
		{ "magma amulet", chance = 1.18 },
	},

	resists = { earth = -20, fire = 100, ice = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 200 } },
		{ element = "physical", damage = { 0, 200 }, chance = 20, length = 5, spread = 3, effect = "blocked hit" },
		{ slows = { by = 0.3, lasts = 30 }, chance = 15, radius = 3, effect = "blocked hit" },
	},

	armor = 58, defense = 35,
	defenses = {
		{ invisible = 10, chance = 15, effect = "blue magic" },
	},
})
