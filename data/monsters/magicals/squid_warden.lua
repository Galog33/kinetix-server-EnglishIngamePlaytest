monster("Squid Warden", {
	health = 16500, experience = 15300, speed = 215,
	outfit = { look = 1059, head = 9, body = 21, legs = 3, feet = 57 },
	race = "undead",
	corpse = 28786,

	bestiary = {
		number = 1669, class = "inkborn", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Secret Library (ice section).",
	},

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },
	avoids = { "fire" },

	says = { "pling pling pling pling!", "The blood in your veins shall freeze!" },

	loot = {
		{ "small sapphire", chance = 67.9, count = 3 },
		{ "platinum coin", chance = 50.4, count = 57 },
		{ "glowing rune", chance = 36, count = 6 },
		{ "frosty heart", chance = 22.4 },
		{ "ultimate mana potion", chance = 17.6 },
		{ "ultimate health potion", chance = 15.8 },
		{ 28568, chance = 15.6 }, -- inkwell
		{ 7441, chance = 13.8 }, -- ice cube
		{ "glacier mask", chance = 8.12 },
		{ "ice rapier", chance = 5.32 },
		{ "crystal mace", chance = 5.03 },
		{ "crystal sword", chance = 4.59 },
		{ "diamond sceptre", chance = 4.21 },
		{ "slime heart", chance = 4.16 },
		{ "piece of dead brain", chance = 4.02 },
		{ "glacier kilt", chance = 2.71 },
		{ "glacier robe", chance = 2.29 },
		{ "sapphire hammer", chance = 0.932 },
		{ "glacial rod", chance = 0.751 },
		{ "crystalline armor", chance = 0.665 },
		{ "leviathan's amulet", chance = 0.276 },
	},

	resists = { fire = -15, ice = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 100, 300 } },
		{ element = "ice", damage = { 100, 200 }, chance = 15, range = 7, missile = "ice" },
		{ element = "ice", damage = { 200, 680 }, chance = 10, range = 7, effect = "ice attack", missile = "small ice" },
		{ element = "ice", damage = { 200, 375 }, chance = 10, length = 3, spread = 2, effect = "ice attack" },
		{ element = "ice", damage = { 230, 480 }, chance = 12, range = 7, radius = 3, effect = "ice tornado", missile = "small ice" },
	},

	armor = 78, defense = 40, mitigation = 3.45,
})
