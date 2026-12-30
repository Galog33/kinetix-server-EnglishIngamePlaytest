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
		{ "great spirit potion", chance = 58.6, count = 18 },
		{ "fire axe", chance = 58.33 },
		{ "ultimate health potion", chance = 52.08, count = 18 },
		{ "fire sword", chance = 52.08 },
		{ "luminous orb", chance = 37.5 },
		{ "small amethyst", chance = 25 },
		{ "gold token", chance = 23.5 },
		{ "small diamond", chance = 20.83 },
		{ "slightly rusted helmet", chance = 20.83 },
		{ "huge chunk of crude iron", chance = 20.5 },
		{ "green gem", chance = 18.75 },
		{ "slightly rusted shield", chance = 18.75 },
		{ "small topaz", chance = 17.5 },
		{ "silver token", chance = 16.67 },
		{ "giant tentacle", chance = 16.67 },
		{ "yellow gem", chance = 16.67 },
		{ "blue gem", chance = 16.67 },
		{ "damaged worm head", chance = 15.5 },
		{ "small ruby", chance = 14.58 },
		{ 281, chance = 14.58 }, -- giant shimmering pearl
		{ "magic sulphur", chance = 14.58 },
		{ 3039, chance = 12.5 }, -- red gem
		{ "small emerald", chance = 10.42 },
		{ "muck rod", chance = 10.42 },
		{ "crystal coin", chance = 6.25 },
		{ "pristine worm head", chance = 5.96 },
		{ "gnome shield", chance = 4.17 },
		{ "crystalline armor", chance = 4.17 },
		{ "gnome sword", chance = 4.17 },
		{ "gnome legs", chance = 3.39 },
		{ "magma coat", chance = 2.11 },
		{ "terra mantle", chance = 2.08 },
		{ "violet gem", chance = 2.08 },
		{ "spellweaver's robe", chance = 1.05 },
		{ "candle stump", chance = 0.452 },
		{ "mallet pommel", chance = 0.398 },
		{ "gnomish footwraps", chance = 0.199 },
		{ "crude wood planks", chance = 0.199 },
		{ "great health potion", chance = 0.075, count = 8 }, -- ASSUMED(15.40): the chance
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
