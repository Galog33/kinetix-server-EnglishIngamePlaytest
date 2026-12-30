monster("Roaring Lion", {
	health = 1000, experience = 800, speed = 105,
	outfit = { look = 570 },
	corpse = 19103,
	illusionable = true, pushes_creatures = false,

	bestiary = {
		number = 981, class = "mammal", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Lion's Rock a few floors down.",
	},

	prefers = { nearest = 100 },
	avoids = { "energy", "poison" },

	says = { "Groarrrr! Rwarrrr!", "Growl!" },

	loot = {
		{ 3031, count = 114 }, -- gold coin
		{ 3577, chance = 25, count = 4 }, -- meat
		{ 3582, chance = 25 }, -- ham
		{ 9691, chance = 16.666, count = 2 }, -- lion's mane
		{ 3035, chance = 10, count = 2 }, -- platinum coin
		{ 3030, chance = 7.692 }, -- small ruby
		{ 3033, chance = 7.142 }, -- small amethyst
		{ 3029, chance = 7.13 }, -- small sapphire
		{ 9057, chance = 6.666 }, -- small topaz
		{ 3077, chance = 2.88 }, -- ankh
		{ 3048, chance = 0.702 }, -- might ring
		{ 3385, chance = 0.574 }, -- crown helmet
	},

	resists = { earth = 20, fire = 20, ice = -10, holy = 50 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 60, attack = 40 },
	},

	armor = 28, defense = 28, mitigation = 1.65,
})
