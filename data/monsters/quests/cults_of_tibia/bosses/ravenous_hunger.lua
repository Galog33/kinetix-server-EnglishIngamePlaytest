monster("Ravenous Hunger", {
	description = "Ravenous Hunger",
	health = 100000, experience = 0, speed = 140,
	outfit = { look = 556 },
	corpse = 6323,
	reward_boss = true,

	boss = { number = 1427, rank = "archfoe" },

	retarget = { every = 4, chance = 20 },
	steady = 95,
	events = { "CultsOfTibiaBossDeath" },

	says = { "SU-*burp* SUFFEEER!" },

	loot = {
		{ "bed of nails", chance = 67 },
		{ "small sapphire", chance = 21, count = 10 },
		{ "great spirit potion", chance = 33.23, count = 5 },
		{ "yellow gem", chance = 12 },
		{ 282, chance = 5 }, -- giant shimmering pearl (brown)
		{ "platinum coin", chance = 68.299, count = 30 },
		{ "lightning legs", chance = 18 },
		{ "sacred tree amulet", chance = 15 },
		{ "wood cape", chance = 9 },
		{ "gold token", chance = 1.532 },
		{ "gold coin", count = 200 },
		{ "small emerald", chance = 19, count = 10 },
		{ "great mana potion", chance = 31.23, count = 5 },
		{ 3039, chance = 12 }, -- red gem
		{ "oriental shoes", chance = 11 },
		{ "torn shirt", chance = 42 },
		{ "fig leaf", chance = 32 },
		{ "luminous orb", chance = 35 },
		{ "wooden spellbook", chance = 4.5 },
		{ "elven legs", chance = 16 },
		{ "small diamond", chance = 21, count = 10 },
		{ "ultimate health potion", chance = 28.23, count = 5 },
		{ "energy bar", chance = 53, count = 5 },
		{ "green gem", chance = 12 },
		{ "broken key ring", chance = 4 },
		{ "muck rod", chance = 10 },
		{ "mysterious remains" },
		{ "cobra crown", chance = 0.4 },
		{ "silver token", chance = 2.5 },
		{ "elven mail", chance = 3 },
	},

	resists = { earth = 100, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 900 } },
	},

	armor = 35, defense = 50,

	summons = {
		most = 4,
		{ "Mutated Bat", most = 1 },
		{ "Mutated Bat", most = 1 },
		{ "Mutated Bat", most = 1 },
		{ "Mutated Bat", most = 1 },
	},
})
