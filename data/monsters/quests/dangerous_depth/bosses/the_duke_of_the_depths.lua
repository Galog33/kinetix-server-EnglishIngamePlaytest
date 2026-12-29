monster("The Duke of the Depths", {
	description = "The Duke Of The Depths",
	health = 350000, experience = 300000, speed = 135,
	outfit = { look = 1047, addons = 3 },
	corpse = 27641,
	reward_boss = true,

	boss = { number = 1520, rank = "bane" },

	retarget = { every = 5, chance = 50 },

	says = { "SzzzSzzz!", "Chhhhhh!" },

	loot = {
		{ "platinum coin", count = 63 },
		{ "mastermind potion" },
		{ "stone skin amulet" },
		{ 27713, count = { 5, 5 } }, -- heavy crystal fragment
		{ "wand of inferno", chance = 75 },
		{ "great mana potion", chance = 64.58, count = 18 },
		{ "blue crystal shard", chance = 60.42 },
		{ "fire axe", chance = 58.33 },
		{ "ultimate health potion", chance = 52.08, count = 18 },
		{ "fire sword", chance = 52.08 },
		{ "great spirit potion", chance = 45.83, count = 18 },
		{ "luminous orb", chance = 37.5 },
		{ "damaged worm head", chance = 27.08 },
		{ "small amethyst", chance = 25 },
		{ "small diamond", chance = 20.83 },
		{ "slightly rusted helmet", chance = 20.83 },
		{ "green gem", chance = 18.75 },
		{ "slightly rusted shield", chance = 18.75 },
		{ "silver token", chance = 16.67 },
		{ "giant tentacle", chance = 16.67 },
		{ "yellow gem", chance = 16.67 },
		{ "blue gem", chance = 16.67 },
		{ "small ruby", chance = 14.58 },
		{ 281, chance = 14.58 }, -- giant shimmering pearl
		{ "magic sulphur", chance = 14.58 },
		{ "huge chunk of crude iron", chance = 12.5 },
		{ 3039, chance = 12.5 }, -- red gem
		{ "small topaz", chance = 10.42 },
		{ "small emerald", chance = 10.42 },
		{ "muck rod", chance = 10.42 },
		{ "gold token", chance = 10.42 },
		{ "crystal coin", chance = 6.25 },
		{ "gnome shield", chance = 4.17 },
		{ "crystalline armor", chance = 4.17 },
		{ "gnome sword", chance = 4.17 },
		{ "terra mantle", chance = 2.08 },
		{ "violet gem", chance = 2.08 },
		{ "gnome legs", chance = 3.39 },
		{ "gnomish cuirass", chance = 3.39 },
	},

	resists = { fire = 100 },
	absorbs = { fire = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 800 } },
		{ element = "fire", damage = { 0, 1000 }, chance = 15, range = 3, length = 6, spread = 8, effect = "fire area" },
		{ element = "fire", damage = { 0, 1000 }, chance = 20, range = 3, length = 9, spread = 4, effect = "burning" },
		{ element = "physical", damage = { 135, 1000 }, chance = 15, radius = 2, effect = "explosion" },
		{ element = "physical", damage = { 0, 1000 }, chance = 15, radius = 8, effect = "hit area" },
	},

	armor = 160, defense = 160,
})
