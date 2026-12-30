-- ASSUMED(15.40): how often each attack comes, its speed, armor.
monster("Ice Horror", {
	description = "Ice Horror",
	health = 542700, experience = 259000, speed = 130,
	outfit = { look = 1881 },
	race = "undead",
	corpse = 52122,
	prey = false, reward_boss = true,

	boss = { number = 2733, rank = "archfoe" },

	loot = {
		{ "crystal coin", count = { 33, 49 } },
		{ "great spirit potion", chance = 50, count = { 31, 58 } },
		{ "supreme health potion", chance = 44.1, count = { 8, 17 } },
		{ "ice rapier", chance = 38.2 },
		{ "yellow gem", chance = 32.4, count = { 5, 10 } },
		{ "ultimate mana potion", chance = 32.4, count = { 13, 25 } },
		{ 3039, chance = 32.4, count = { 5, 10 } }, -- red gem
		{ "great mana potion", chance = 32.4, count = { 36, 67 } },
		{ "ultimate health potion", chance = 29.4, count = { 23, 36 } },
		{ "strong mana potion", chance = 26.5, count = { 54, 90 } },
		{ "pair of earmuffs", chance = 23.5, count = 2 },
		{ 3007, chance = 23.5 }, -- crystal ring
		{ "frosty heart", chance = 23.5 },
		{ "ultimate spirit potion", chance = 17.6, count = { 12, 24 } },
		{ "blue gem", chance = 14.7, count = 3 },
		{ 7441, chance = 11.8 }, -- ice cube
		{ "crystal mace", chance = 11.8 },
		{ "glacier amulet", chance = 11.8 },
		{ "giant emerald", chance = 8.82, count = 2 },
		{ "giant ruby", chance = 5.88, count = { 2, 2 } },
		{ "giant sapphire", chance = 5.88, count = { 2, 2 } },
		{ "shard", chance = 2.94 },
		{ 52726, chance = 2.94 }, -- icy scales
		{ 52727, chance = 2.94 }, -- icy horns
		{ 52658, chance = 1 }, -- icy crypt rune. ASSUMED(15.40): the chance
	},

	resists = { ice = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 400, 900 } },
		{ element = "ice", damage = { 600, 1100 }, chance = 16, range = 7, radius = 2, effect = "ice area", missile = "ice", aim = "target" },
		{ element = "ice", damage = { 700, 1300 }, chance = 14, length = 6, spread = 3, effect = "giant ice" },
		{ element = "ice", damage = { 600, 1100 }, chance = 12, radius = 4, effect = "ice tornado" },
	},

	armor = 85, defense = 85,
})
