monster("The Baron from Below", {
	description = "The Baron From Below",
	health = 350000, experience = 50000, speed = 120,
	outfit = { look = 1045 },
	corpse = 27633,
	reward_boss = true,

	boss = { number = 1518, rank = "bane" },

	events = { "DepthWarzoneBossDeath", "TheBaronFromBelowThink" },

	says = { "Krrrk!" },

	loot = {
		{ "platinum coin", count = 58 },
		{ "mastermind potion" },
		{ "stone skin amulet" },
		{ 27713 }, -- heavy crystal fragment
		{ "wand of inferno", chance = 72.92 },
		{ "violet crystal shard", chance = 64.58 },
		{ "ultimate health potion", chance = 62.5, count = 18 },
		{ "fire sword", chance = 56.25 },
		{ "great spirit potion", chance = 54.17, count = 18 },
		{ "magic sulphur", chance = 45.83 },
		{ "great mana potion", chance = 43.75, count = 18 },
		{ "crystal mace", chance = 37.5 },
		{ "silver token", chance = 33.33 },
		{ "small emerald", chance = 20.83 },
		{ "huge chunk of crude iron", chance = 20.83 },
		{ "slightly rusted shield", chance = 18.75 },
		{ "slightly rusted helmet", chance = 16.67 },
		{ 3039, chance = 14.58 }, -- red gem
		{ "luminous orb", chance = 14.58 },
		{ "longing eyes", chance = 14.58 },
		{ "small diamond", chance = 12.5 },
		{ "small topaz", chance = 12.5 },
		{ "small ruby", chance = 12.5 },
		{ "violet gem", chance = 12.5 },
		{ 27622, chance = 12.5 }, -- chitinous mouth (baron)
		{ "calopteryx cape", chance = 10.42 },
		{ "blue gem", chance = 10.42 },
		{ "yellow gem", chance = 10.42 },
		{ "gold ingot", chance = 8.33 },
		{ "gold token", chance = 8.33 },
		{ "crystal coin", chance = 8.33 },
		{ "green gem", chance = 8.33 },
		{ "small amethyst", chance = 6.25 },
		{ "huge shell", chance = 4.17 },
		{ "magma coat", chance = 4.17 },
		{ "slimy leg", chance = 4.17 },
		{ "badger boots", chance = 4.17 },
		{ "spellbook of warding", chance = 2.08 },
		{ "gnome sword", chance = 4.17 },
		{ "gnome armor", chance = 3.39 },
	},

	resists = { fire = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 550 } },
		{ element = "physical", damage = { 0, 1000 }, chance = 15, radius = 8, effect = "hit area" },
		{ element = "earth", damage = { 0, 1000 }, chance = 15, length = 8, spread = 5, effect = "yellow rings" },
		{ element = "earth", damage = { 0, 1000 }, chance = 15, length = 8, spread = 9, effect = "poff" },
		{ element = "death", damage = { 0, 1000 }, radius = 3, effect = "death area" },
		{ element = "earth", damage = { 0, 1000 }, chance = 15, radius = 5, effect = "small plants" },
	},

	armor = 160, defense = 160,
})
