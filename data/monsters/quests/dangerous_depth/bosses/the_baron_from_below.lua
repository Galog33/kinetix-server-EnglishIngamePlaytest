monster("The Baron from Below", {
	description = "The Baron From Below",
	health = 350000, experience = 300000, speed = 120,
	outfit = { look = 1045, addons = 3 },
	corpse = 27633,
	reward_boss = true,

	boss = { number = 1518, rank = "bane" },


	says = { "Krrrk!" },

	loot = {
		{ "platinum coin", count = 58 },
		{ "mastermind potion" },
		{ "stone skin amulet" },
		{ 27713, count = { 5, 5 } }, -- heavy crystal fragment
		{ "wand of inferno", chance = 72.92 },
		{ "violet crystal shard", chance = 64.58 },
		{ "ultimate health potion", chance = 62.5, count = 18 },
		{ "fire sword", chance = 56.25 },
		{ "great mana potion", chance = 55, count = 18 },
		{ "great spirit potion", chance = 54.17, count = 18 },
		{ "magic sulphur", chance = 45.83 },
		{ "crystal mace", chance = 37.5 },
		{ "silver token", chance = 22.5 },
		{ "small emerald", chance = 20.83 },
		{ "huge chunk of crude iron", chance = 20.83 },
		{ 27622, chance = 20.4 }, -- chitinous mouth (baron)
		{ "yellow gem", chance = 20.4 },
		{ "small amethyst", chance = 19.3 },
		{ "slightly rusted shield", chance = 18.75 },
		{ "blue gem", chance = 18.5 },
		{ "green gem", chance = 18.5 },
		{ "slightly rusted helmet", chance = 16.67 },
		{ 3039, chance = 14.58 }, -- red gem
		{ "luminous orb", chance = 14.58 },
		{ "longing eyes", chance = 14.58 },
		{ "small diamond", chance = 12.5 },
		{ "small topaz", chance = 12.5 },
		{ "small ruby", chance = 12.5 },
		{ "gold ingot", chance = 8.33 },
		{ "gold token", chance = 8.33 },
		{ "crystal coin", chance = 8.33 },
		{ "huge shell", chance = 4.17 },
		{ "magma coat", chance = 4.17 },
		{ "slimy leg", chance = 4.17 },
		{ "badger boots", chance = 4.17 },
		{ "violet gem", chance = 3.82 },
		{ "calopteryx cape", chance = 3.61 },
		{ "gnome armor", chance = 3.39 },
		{ "gnome shield", chance = 2.34 },
		{ "spellbook of warding", chance = 2.08 },
		{ "gnome sword", chance = 0.814 },
		{ "candle stump", chance = 0.651 },
		{ "mallet head", chance = 0.425 },
		{ "plan for a makeshift armour", chance = 0.212 },
	},

	resists = { fire = 100 },
	absorbs = { fire = 100 },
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
