monster("Parder", {
	health = 1200, experience = 1100, speed = 115,
	outfit = { look = 1533, head = 85, body = 1, legs = 85, feet = 105, addons = 3 },
	corpse = 39204,

	bestiary = {
		number = 2256, class = "mammal", kills = { 50, 500, 1000 }, points = 25, stars = 3, occurrence = "uncommon",
		places = "In almost all grass areas in Tibia, also found in Rookgaard and Dawnport.",
	},

	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },

	says = { "Grrroaaar!" },
	shouts = { "FCHHH!" },

	loot = {
		{ "Gold Coin", count = 285 },
		{ "Ham", chance = 24.67 },
		{ "Parder Fur", chance = 19.07 },
		{ "Parder Tooth", chance = 14.32, count = 2 },
		{ "Red Crystal Fragment", chance = 14.03 },
		{ "Strong Health Potion", chance = 7.56, count = 3 },
		{ "Barbarian Axe", chance = 4.54 },
		{ 7385, chance = 1.51 }, -- Crimson Sword
	},

	resists = { physical = 10, earth = 15, fire = -10, ice = 15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 275 } },
		{ element = "physical", damage = { 126, 262 }, every = 2.5, chance = 47, range = 1, effect = "big scratch" },
		{ element = "physical", damage = { 260, 300 }, every = 2.85, chance = 15, length = 5, spread = 3, effect = "groundshaker" },
	},

	armor = 33, defense = 90, mitigation = 1.15,
})
