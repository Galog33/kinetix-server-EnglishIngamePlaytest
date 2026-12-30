monster("Broken Shaper", {
	health = 2200, experience = 1800, speed = 155,
	outfit = { look = 932, head = 94, body = 76, feet = 82, addons = 1 },
	corpse = 25068,

	bestiary = {
		number = 1321, class = "humanoid", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Astral Shaper Dungeon, Astral Shaper Ruins, Old Masonry",
	},

	retarget = false,
	steady = 98,
	avoids = { "fire", "poison" },

	says = { "<grunt>", "Raar!!" },

	loot = {
		{ 3031, chance = 100.32, count = 165 }, -- gold coin
		{ 3035, chance = 70.32, count = 2 }, -- platinum coin
		{ 24383, chance = 20, count = 2 }, -- cave turnip
		{ 24385, chance = 20 }, -- cracked alabaster vase
		{ 24384, chance = 17 }, -- ancient belt buckle
		{ 24386, chance = 13 }, -- rhino horn carving
		{ 3577, chance = 9.61, count = 2 }, -- meat
		{ 3147, chance = 8.04 }, -- blank rune
		{ 239, chance = 7 }, -- great health potion
		{ 3725, chance = 6.5, count = 2 }, -- brown mushroom
		{ 5021, chance = 5, count = 3 }, -- orichalcum pearl
		{ 5913, chance = 5 }, -- brown piece of cloth
		{ 3029, chance = 5 }, -- small sapphire
		{ 22193, chance = 4.2 }, -- onyx chip
		{ 3030, chance = 4.07 }, -- small ruby
		{ 24390, chance = 4 }, -- ancient coin
		{ "rusted armor", chance = 2.91 },
		{ 3098, chance = 2.66 }, -- ring of healing
		{ 5914, chance = 2 }, -- yellow piece of cloth
		{ "coral brooch", chance = 1.55 },
		{ 5912, chance = 1 }, -- blue piece of cloth
		{ 3284, chance = 1 }, -- ice rapier
		{ 3046, chance = 1 }, -- magic light wand
		{ "white piece of cloth", chance = 0.998 },
		{ "green piece of cloth", chance = 0.698 },
		{ "red piece of cloth", chance = 0.552 },
		{ 3079, chance = 0.23 }, -- boots of haste
	},

	resists = { physical = 10, energy = -15, earth = 30, fire = -15, ice = 20, holy = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 200 } },
		{ element = "physical", damage = { 0, 150 }, chance = 35, range = 7, missile = "small stone" },
		{ element = "physical", damage = { 0, 100 }, chance = 35, length = 5, effect = "red sound" },
	},

	armor = 37, defense = 25, mitigation = 2.31,
	defenses = {
		{ hastens = { by = 0.336, lasts = 2 }, chance = 10, effect = "red magic" },
		{ heals = { 0, 250 }, chance = 15, effect = "blue magic" },
	},
})
