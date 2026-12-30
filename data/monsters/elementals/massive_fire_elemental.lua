monster("Massive Fire Elemental", {
	health = 1800, experience = 1400, speed = 119,
	outfit = { look = 242 },
	race = "fire",
	corpse = 6323,
	light = { level = 5, color = 206 },

	bestiary = {
		number = 313, class = "elemental", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Demon Forge, Deeper Banuta, Hero Cave, Hot Spot, Fury Dungeon.",
	},

	prefers = { nearest = 80, random = 20 },
	avoids = { "energy", "poison" },

	loot = {
		{ "gold coin", chance = 50, count = 100 },
		{ "gold coin", chance = 25, count = 100 },
		{ "gold coin", chance = 25, count = 12 },
		{ "platinum coin", chance = 14.8 },
		{ 8895, chance = 8.02 }, -- rusted armor
		{ "small ruby", chance = 6.1, count = 2 },
		{ "might ring", chance = 3.46 },
		{ "wand of inferno", chance = 2.24 },
		{ "magma amulet", chance = 1.3 },
		{ "magma boots", chance = 0.56 },
		{ "fire sword", chance = 0.53 },
		{ "magma legs", chance = 0.21 },
	},

	resists = { physical = 50, energy = 30, fire = 100, ice = -15, death = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 300 } },
		{ leaves = "fire field", chance = 10, range = 7, radius = 3, missile = "fire" },
		{ leaves = "fire field", chance = 10, range = 7, radius = 3, missile = "fire", aim = "target" },
		{ element = "fire", damage = { 200, 700 }, chance = 10, length = 7, effect = "fire area" },
		{ element = "fire", damage = { 60, 250 }, chance = 15, radius = 3, effect = "explosion hit" },
		{ "massive fire elemental soulfire", chance = 15 },
	},

	armor = 57, defense = 30, mitigation = 2.09,
})
