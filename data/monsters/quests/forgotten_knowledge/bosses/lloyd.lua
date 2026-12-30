monster("Lloyd", {
	description = "Lloyd",
	health = 64000, experience = 50000, speed = 200,
	outfit = { look = 940 },
	race = "venom",
	corpse = 24927,
	reward_boss = true,

	boss = { number = 1329, rank = "archfoe" },

	retarget = { every = 4, chance = 20 },
	flees_below = 1,

	loot = {
		{ "gold coin", count = 329 },
		{ "platinum coin", count = 35 },
		{ 3100 }, -- ring of healing
		{ "wand of starstorm" },
		{ "mastermind potion" },
		{ "violet crystal shard", chance = 71.79, count = 5 },
		{ "blue crystal shard", chance = 69.23, count = 5 },
		{ "great spirit potion", chance = 61.54, count = 10 },
		{ "ultimate health potion", chance = 56.41, count = 10 },
		{ "green crystal shard", chance = 56.41, count = 5 },
		{ "great mana potion", chance = 46.15, count = 10 },
		{ "luminous orb", chance = 41.03 },
		{ 23542, chance = 38.46 }, -- collar of blue plasma
		{ "gold token", chance = 30.77 },
		{ 282, chance = 30.77 }, -- giant shimmering pearl
		{ "rusted armor", chance = 28.21 },
		{ 3039, chance = 28.21 }, -- red gem
		{ "small emerald", chance = 25.64, count = 10 },
		{ "small amethyst", chance = 25.64, count = 12 },
		{ "silver token", chance = 25.64 },
		{ "small topaz", chance = 20.51, count = 10 },
		{ "small ruby", chance = 17.95, count = 18 },
		{ "spellbook of warding", chance = 15.38 },
		{ "yellow gem", chance = 12.82 },
		{ "small diamond", chance = 10.26, count = 10 },
		{ "white piece of cloth", chance = 10.26, count = 3 },
		{ "piece of hell steel", chance = 10.26, count = 3 },
		{ "blue gem", chance = 10.26 },
		{ "green gem", chance = 10.26 },
		{ "lightning legs", chance = 7.69 },
		{ "violet gem", chance = 7.69 },
		{ "spellweaver's robe", chance = 5.13 },
		{ "demon helmet", chance = 5.13 },
		{ "magic sulphur", chance = 5.02 },
		{ "piece of royal steel", chance = 3.16, count = 2 },
		{ "boots of haste", chance = 2.56 },
		{ "rift lance", chance = 1.98 },
		{ "enchanted chicken wing", chance = 1.1 },
		{ "lunar staff", chance = 0.99 },
		{ 24959, chance = 0.5, unique = true }, -- part of a rune
		{ "pillow backpack", chance = 0.256 },
		{ "spellbook of enlightenment", chance = 0.19 }, -- ASSUMED(15.40): the chance
	},

	resists = { fire = 5, holy = 10, death = 50 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 200, 1400 } },
		{ element = "energy", damage = { 330, 660 }, chance = 12, length = 6, effect = "purple energy" },
		{ "lloyd wave", damage = { 430, 560 }, chance = 12 },
		{ "lloyd wave2", damage = { 230, 460 }, chance = 12 },
		{ "lloyd wave3", damage = { 430, 660 }, chance = 12 },
	},

	armor = 55, defense = 55, mitigation = 3.74,
	defenses = {
		{ heals = { 180, 250 }, chance = 15 },
	},
})
