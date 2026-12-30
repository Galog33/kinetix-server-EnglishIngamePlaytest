monster("Icecold Book", {
	health = 21000, experience = 12750, speed = 220,
	outfit = { look = 1061, head = 87, body = 85, legs = 79 },
	race = "ink",
	corpse = 28774,

	bestiary = {
		number = 1664, class = "inkborn", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Secret Library (ice section).",
	},

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },
	avoids = { "fire" },

	says = { "grawuz grawuz grawuz!", "The temperature drops sub zero!" },

	loot = {
		{ "platinum coin", count = 8 },
		{ "book page", chance = 62.3 },
		{ "small diamond", chance = 45.8 },
		{ "small sapphire", count = 8, chance = 27.4 },
		{ "ice rapier", chance = 21.2 },
		{ "ultimate mana potion", chance = 21.1 },
		{ "ultimate health potion", chance = 18.6 },
		{ "quill", chance = 18.3 },
		{ "silken bookmark", chance = 17.2 },
		{ "glacier mask", chance = 13.7 },
		{ "frosty heart", chance = 12.7 },
		{ "diamond sceptre", chance = 6.44 },
		{ "glacier kilt", chance = 4.73 },
		{ 7441, chance = 4.72 }, -- ice cube
		{ "glacier shoes", chance = 3.45 },
		{ "crystal mace", chance = 2.68 },
		{ "glacier robe", chance = 1.76 },
		{ "sapphire hammer", chance = 1.74 },
		{ "strange helmet", chance = 1.67 },
		{ "crystalline armor", chance = 0.856 },
		{ "glacial rod", chance = 0.653 },
		{ "leviathan's amulet", chance = 0.145 },
	},

	resists = { fire = -10, ice = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 100, 200 } },
		{ element = "ice", damage = { 700, 850 }, every = 1, chance = 10, range = 7, effect = "ice attack", missile = "small ice" },
		{ element = "ice", damage = { 100, 380 }, every = 1, chance = 10, range = 7, effect = "ice attack", missile = "small ice" },
		{ element = "ice", damage = { 350, 980 }, chance = 15, length = 5, effect = "ice attack", missile = "small ice" },
		{ element = "ice", damage = { 230, 880 }, every = 1, chance = 12, range = 7, radius = 3, effect = "ice tornado", missile = "small ice" },
	},

	armor = 82, defense = 40, mitigation = 3.45,
})
