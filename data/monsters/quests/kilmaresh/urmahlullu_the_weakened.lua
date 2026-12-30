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
		{ "ultimate mana potion", chance = 57.8, count = 31 },
		{ "supreme health potion", chance = 53.85, count = 28 },
		{ "yellow gem", chance = 37.6 },
		{ 3039, chance = 36.4, count = 2 }, -- red gem
		{ "ultimate spirit potion", chance = 36.4, count = 8 },
		{ "lightning pendant", chance = 30.77 },
		{ "royal star", chance = 29.4, count = 168 },
		{ "berserk potion", chance = 23.08, count = 15 },
		{ "bullseye potion", chance = 23.08, count = 15 },
		{ "magma coat", chance = 23.08 },
		{ "flash arrow", chance = 19.23, count = 175 },
		{ "magma amulet", chance = 19.23 },
		{ "gold ingot", chance = 19.23 },
		{ "mastermind potion", chance = 15.6 },
		{ "blue gem", chance = 15.38 },
		{ "magma monocle", chance = 15.38 },
		{ 31263, chance = 15.3 }, -- ring of secret thoughts
		{ "crystal coin", chance = 11.54, count = 5 },
		{ "silver token", chance = 7.69, count = 5 },
		{ "violet gem", chance = 7.69 },
		{ "urmahlullu's paw", chance = 7.69 },
		{ 281, chance = 7.69 }, -- giant shimmering pearl
		{ "urmahlullu's tail", chance = 6.98 },
		{ "lightning legs", chance = 6.4 },
		{ 49271, chance = 5.2, count = 19 }, -- transcendence potion
		{ "giant sapphire", chance = 3.85 },
		{ "sunray emblem", chance = 3.85 },
		{ "urmahlullu's mane", chance = 3.85 },
		{ "giant emerald", chance = 3.49 },
		{ "giant ruby", chance = 3.49 },
		{ 31557, chance = 3.36 }, -- enchanted blister ring
		{ 50150, chance = 2.45 }, -- ring of orange plasma
		{ "tagralt blade", chance = 1.85 },
		{ "winged boots", chance = 1.85 },
		{ 30403, chance = 1.74 }, -- enchanted theurgic amulet
		{ "rainbow necklace", chance = 1.16 },
		{ "blue and golden cordon", chance = 1.03 },
		{ "sun medal", chance = 0.58 },
		{ "golden bijou", chance = 0.58 },
		{ "winged backpack", chance = 0.25 },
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
