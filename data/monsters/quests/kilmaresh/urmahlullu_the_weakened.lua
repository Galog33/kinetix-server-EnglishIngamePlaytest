monster("Urmahlullu the Weakened", {
	description = "Urmahlullu the Weakened",
	health = 512000, born_with = 100000, experience = 55000, speed = 95,
	outfit = { look = 1197, addons = 3 },
	corpse = 31413,
	reward_boss = true,

	boss = { number = 1811, rank = "archfoe" },

	steady = 70,

	says = { "You will regret this!", "Now you have to die!" },

	loot = {
		{ "platinum coin", count = 9 },
		{ "green gem", count = 2 },
		{ "energy bar" },
		{ "ultimate mana potion", chance = 73.08, count = 31 },
		{ "supreme health potion", chance = 53.85, count = 28 },
		{ 3039, chance = 53.85, count = 2 }, -- red gem
		{ "lightning pendant", chance = 30.77 },
		{ "berserk potion", chance = 23.08, count = 15 },
		{ "bullseye potion", chance = 23.08, count = 15 },
		{ "magma coat", chance = 23.08 },
		{ "royal star", chance = 19.23, count = 168 },
		{ "flash arrow", chance = 19.23, count = 175 },
		{ "ultimate spirit potion", chance = 19.23, count = 8 },
		{ "magma amulet", chance = 19.23 },
		{ "gold ingot", chance = 19.23 },
		{ "blue gem", chance = 15.38 },
		{ "magma monocle", chance = 15.38 },
		{ "yellow gem", chance = 15.38 },
		{ "crystal coin", chance = 11.54, count = 5 },
		{ "silver token", chance = 7.69, count = 5 },
		{ "violet gem", chance = 7.69 },
		{ "urmahlullu's paw", chance = 7.69 },
		{ 281, chance = 7.69 }, -- giant shimmering pearl
		{ "mastermind potion", chance = 3.85 },
		{ "tagralt blade", chance = 1.85 },
		{ "giant sapphire", chance = 3.85 },
		{ 31263, chance = 3.85 }, -- ring of secret thoughts
		{ "sunray emblem", chance = 3.85 },
		{ "urmahlullu's mane", chance = 3.85 },
		{ "winged boots", chance = 1.85 },
		{ "urmahlullu's tail", chance = 6.98 },
		{ "lightning legs", chance = 6.4 },
		{ "giant emerald", chance = 3.49 },
		{ "giant ruby", chance = 3.49 },
		{ 30403, chance = 1.74 }, -- enchanted theurgic amulet
		{ "sun medal", chance = 0.58 },
		{ "golden bijou", chance = 0.58 },
		{ "winged backpack", chance = 0.25 },
		{ "rainbow necklace", chance = 1.16 },
		{ 30403, chance = 0.16 }, -- enchanted theurgic amulet
		{ "sun medal", chance = 0.16 },
		{ "sunray emblem", chance = 0.16 },
	},

	resists = { energy = 10, fire = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 50, 1100 } },
		{ element = "fire", damage = { 500, 800 }, every = 3, chance = 20, radius = 4, effect = "fire area" },
		{ element = "fire", damage = { 550, 800 }, chance = 20, radius = 3, effect = "fire area" },
		{ "urmahlulluring", damage = { 450, 600 }, chance = 18 },
	},

	armor = 84, defense = 84,
})
