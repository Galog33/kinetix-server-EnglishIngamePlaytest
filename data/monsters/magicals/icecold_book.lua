monster("Icecold Book", {
	health = 21000, experience = 12750, speed = 220,
	outfit = { look = 1061, head = 87, body = 85, legs = 79 },
	race = "ink",
	corpse = 28774,

	bestiary = {
		number = 1664, class = "magical", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Secret Library (ice section).",
	},

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },
	avoids = { "fire" },

	loot = {
		{ "platinum coin", count = 8 },
		{ "book page", count = 3 },
		{ "small diamond", count = 8 },
		{ "small sapphire", count = 8 },
		{ "quill", count = 8 },
		{ "ultimate health potion", count = 8 },
		{ "ultimate mana potion", count = 8 },
		{ "diamond sceptre" },
		{ "frosty heart", count = 8 },
		{ "glacier mask", chance = 0.35 },
		{ "ice rapier", chance = 0.25 },
		{ "silken bookmark", count = 8 },
		{ "crystal mace", chance = 0.25 },
		{ "glacier kilt", chance = 0.25 },
		{ "glacier robe", chance = 0.25 },
		{ "glacier shoes", chance = 0.35 },
		{ "strange helmet", chance = 1 },
		{ "sapphire hammer", chance = 0.3 },
		{ 7441 }, -- ice cube
		{ "glacial rod", chance = 0.15 },
		{ "crystalline armor", chance = 0.25 },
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

	armor = 82, defense = 40, mitigation = 2.16,
})
