monster("Wardragon", {
	health = 6960, experience = 5340, speed = 165,
	outfit = { look = 1708 },
	corpse = 44656,

	bestiary = {
		number = 2458, class = "dragon", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Nimmersatt's Breeding Ground",
	},

	prefers = { nearest = 100 },

	says = { "Just Look at me!", "I'll stare you down", "Let me have a look" },

	loot = {
		{ "Platinum Coin", chance = 52.56, count = 30 },
		{ "Wardragon Claw", chance = 14.42 },
		{ "Nimmersatt's Seal", chance = 10.62 },
		{ "Dragon Tongue", chance = 8.45 },
		{ "Wardragon Tooth", chance = 6.33 },
		{ "Gold Ingot", chance = 6.007 },
		{ "ultimate health potion", chance = 4.95 },
		{ "Onyx Chip", chance = 4.65, count = 2 },
		{ "Black Pearl", chance = 4 },
		{ "ultimate mana potion", chance = 1.84 },
		{ "White Gem", chance = 1 },
		{ "Dragonbone Staff", chance = 0.74 },
	},

	resists = { energy = -5, earth = -10, fire = 40, ice = -10, holy = -5, death = 15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 450 } },
		{ element = "death", damage = { 250, 400 }, every = 2.5, chance = 20, radius = 4, effect = "death area", aim = "target" },
		{ element = "fire", damage = { 300, 400 }, every = 3, chance = 25, length = 8, spread = 4, effect = "explosion hit" },
		{ element = "physical", damage = { 275, 400 }, every = 3, chance = 20, radius = 4, effect = "poff", aim = "target" },
		{ element = "physical", damage = { 250, 300 }, every = 3, chance = 15, range = 2, effect = "big scratch" },
	},

	armor = 80, defense = 80, mitigation = 3.5,
})
