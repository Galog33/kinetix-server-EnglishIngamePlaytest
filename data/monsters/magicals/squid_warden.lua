monster("Squid Warden", {
	health = 16500, experience = 15300, speed = 215,
	outfit = { look = 1059, head = 9, body = 21, legs = 3, feet = 57 },
	race = "undead",
	corpse = 28786,

	bestiary = {
		number = 1669, class = "magical", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Secret Library (ice section).",
	},

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },
	avoids = { "fire" },

	loot = {
		{ "platinum coin", chance = 11, count = 57 },
		{ "glowing rune", chance = 0.8, count = 4 },
		{ "small sapphire", chance = 0.9, count = 4 },
		{ "frosty heart", chance = 11, count = 4 },
		{ 7441, chance = 20 }, -- ice cube
		{ 28568, chance = 20 }, -- inkwell
		{ "ultimate health potion", chance = 10.003, count = 4 },
		{ "ultimate mana potion", chance = 10.003, count = 4 },
		{ "ice rapier", chance = 0.5 },
		{ "glacier mask", chance = 0.4 },
		{ "piece of dead brain", chance = 10.001, count = 4 },
		{ "crystal sword", chance = 0.3 },
		{ "glacier robe", chance = 0.15 },
		{ "glacier kilt", chance = 0.15 },
		{ "slime heart", chance = 10.002, count = 4 },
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

	armor = 78, defense = 40, mitigation = 2.16,
})
