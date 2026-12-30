monster("Memory of a Carnisylvan", {
	health = 3800, experience = 1850, speed = 52,
	outfit = { look = 1418, head = 23, body = 98, legs = 22, feet = 61, addons = 1 },
	corpse = 36890,

	prefers = { nearest = 100 },
	distance = 4,

	loot = {
		{ "gold coin", chance = 98.9, count = 75 },
		{ "great spirit potion", chance = 12 },
		{ "fire mushroom", chance = 8.27, count = 3 },
		{ "small topaz", chance = 6.81, count = 2 },
		{ "emerald bangle", chance = 4.97 },
		{ 3135, chance = 4.89 }, -- wooden trash
		{ 281, chance = 3.29 }, -- giant shimmering pearl
		{ "mushroom pie", chance = 2.82 },
		{ "bottle of champagne", chance = 0.752 },
		{ "gemmed figurine", chance = 0.706 },
		{ "special fx box", chance = 0.376 },
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 100 } },
		{ element = "earth", damage = { 0, 100 }, chance = 40, range = 5, radius = 4, effect = "poison area", missile = "small earth", aim = "target" },
		{ element = "earth", damage = { 0, 100 }, chance = 20, range = 5, effect = "poison area", missile = "small earth" },
	},

	armor = 37, defense = 37, mitigation = 2.07,
	defenses = {
		{ hastens = { by = 0.25, lasts = 5 }, chance = 8, effect = "green magic" },
	},
})
