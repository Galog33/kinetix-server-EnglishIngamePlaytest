monster("Dragolisk", {
	health = 6180, experience = 4650, speed = 185,
	outfit = { look = 1707 },
	corpse = 44654,

	bestiary = {
		number = 2456, class = "dragon", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Nimmersatt's Breeding Ground",
	},

	prefers = { nearest = 100 },

	says = { "Just Look at me!", "I'll stare you down", "Let me have a look" },

	loot = {
		{ "Platinum Coin", chance = 52.61, count = 46 },
		{ "Dragolisk Poison Gland", chance = 12.6 },
		{ "Nimmersatt's Seal", chance = 8.32 },
		{ 282, chance = 7.58 },
		{ 3039, chance = 7.56 }, -- red gem
		{ "Dragolisk Eye", chance = 5.51 },
		{ "Green Gem", chance = 4.38 },
		{ "ultimate health potion", chance = 2.21 },
		{ "Dragon's Tail", chance = 1.003 },
		{ "ultimate mana potion", chance = 0.87 },
		{ "Dragon Shield", chance = 0.4 },
	},

	resists = { physical = 15, earth = -10, fire = 40, ice = -5, holy = -15, death = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 200 } },
		{ element = "physical", damage = { 220, 250 }, every = 3, chance = 27, length = 7, effect = "explosion" },
		{ element = "physical", damage = { 200, 250 }, every = 2.5, chance = 25, radius = 4, effect = "poff", aim = "target" },
		{ "death chain", damage = { 250, 300 }, every = 2.5, chance = 20, range = 7 },
	},

	armor = 86, defense = 86, mitigation = 3.36,
})
