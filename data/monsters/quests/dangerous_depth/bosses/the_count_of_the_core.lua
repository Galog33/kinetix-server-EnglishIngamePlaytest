monster("The Count of the Core", {
	description = "The Count Of The Core",
	health = 500000, experience = 300000, speed = 135,
	outfit = { look = 1046 },
	corpse = 27637,
	reward_boss = true,

	boss = { number = 1519, rank = "bane" },

	retarget = { every = 5, chance = 10 },

	says = { "Shluush!", "Sluuurp!" },

	loot = {
		{ "platinum coin", count = 54 },
		{ 27713, count = { 5, 5 } }, -- heavy crystal fragment
		{ "mastermind potion", count = 3 },
		{ "stone skin amulet" },
		{ "amber staff", chance = 67.5 },
		{ "fire sword", chance = 63.1 },
		{ "great mana potion", chance = 60, count = 23 },
		{ "green crystal shard", chance = 60 },
		{ "wand of inferno", chance = 60 },
		{ "ultimate health potion", chance = 55.4, count = 15 },
		{ "great spirit potion", chance = 54 },
		{ "magic sulphur", chance = 40.68 },
		{ 27626, chance = 23.73 }, -- chitinous mouth (count)
		{ "blue gem", chance = 22.03 },
		{ "luminous orb", chance = 21.2 },
		{ "small amethyst", chance = 20.4 },
		{ "small topaz", chance = 20, count = 10 },
		{ "yellow gem", chance = 20 },
		{ 3039, chance = 20 }, -- red gem
		{ "green gem", chance = 20 },
		{ "slightly rusted helmet", chance = 20 },
		{ "gold token", chance = 20 },
		{ "small emerald", chance = 18.64 },
		{ "huge chunk of crude iron", chance = 17.7, count = 3 },
		{ "small diamond", chance = 17.3 },
		{ "slightly rusted shield", chance = 16.95 },
		{ "huge spiky snail shell", chance = 13.9 },
		{ "small ruby", chance = 13.56 },
		{ 282, chance = 11.3 }, -- giant shimmering pearl
		{ "silver token", chance = 10.1 },
		{ "crystal coin", chance = 6.78 },
		{ "harpoon of a giant snail", chance = 5.08 },
		{ "gnome shield", chance = 5.08 },
		{ "gnome helmet", chance = 3.39 },
		{ "magma coat", chance = 3.39 },
		{ "gnome sword", chance = 3.39 },
		{ "violet gem", chance = 3.39 },
		{ "crystalline armor", chance = 1.69 },
		{ "giant sword", chance = 1.69 },
		{ "guardian axe", chance = 1.69 },
		{ "twiceslicer", chance = 1.69 },
		{ "tinged pot", chance = 1.69 },
		{ "candle stump", chance = 1.17 },
		{ "mallet handle", chance = 0.293 },
	},

	resists = { fire = 100 },
	absorbs = { fire = 75 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 900 } },
		{ element = "death", damage = { 0, 1500 }, every = 6, chance = 20, range = 3, length = 9, effect = "death area" },
		{ element = "death", damage = { 0, 1500 }, every = 4, chance = 20, range = 3, length = 9, spread = 4, effect = "small clouds" },
		{ element = "physical", damage = { 0, 1500 }, every = 4, chance = 15, radius = 8, effect = "hit area" },
		{ element = "death", damage = { 0, 1500 }, every = 4, chance = 15, radius = 8, effect = "black smoke" },
	},

	armor = 160, defense = 160,
})
