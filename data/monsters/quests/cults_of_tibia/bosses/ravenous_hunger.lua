monster("Ravenous Hunger", {
	description = "Ravenous Hunger",
	health = 100000, experience = 0, speed = 140,
	outfit = { look = 556 },
	corpse = 6323,
	reward_boss = true,

	boss = { number = 1427, rank = "archfoe" },

	retarget = { every = 4, chance = 20 },
	steady = 95,

	says = { "SU-*burp* SUFFEEER!" },

	loot = {
		{ "gold coin", count = 200 },
		{ "mysterious remains" },
		{ "platinum coin", chance = 68.299, count = 30 },
		{ "bed of nails", chance = 67 },
		{ "energy bar", chance = 53, count = 5 },
		{ "torn shirt", chance = 42 },
		{ "luminous orb", chance = 35 },
		{ "great spirit potion", chance = 33.23, count = 5 },
		{ "fig leaf", chance = 32 },
		{ "great mana potion", chance = 31.23, count = 5 },
		{ "ultimate health potion", chance = 28.23, count = 5 },
		{ "blue gem", chance = 24.6 },
		{ "small topaz", chance = 21.6 },
		{ "small sapphire", chance = 21, count = 10 },
		{ "small diamond", chance = 21, count = 10 },
		{ "small emerald", chance = 19, count = 10 },
		{ "magic sulphur", chance = 17.5 },
		{ "small amethyst", chance = 15.8 },
		{ "sacred tree amulet", chance = 15 },
		{ "terra boots", chance = 14 },
		{ "yellow gem", chance = 12 },
		{ 3039, chance = 12 }, -- red gem
		{ "green gem", chance = 12 },
		{ "mammoth fur cape", chance = 11.1 },
		{ "jade hat", chance = 11.1 },
		{ "oriental shoes", chance = 11 },
		{ "muck rod", chance = 10 },
		{ "wood cape", chance = 9 },
		{ "violet gem", chance = 6.43 },
		{ "terra mantle", chance = 6.43 },
		{ "lightning legs", chance = 5.05 },
		{ 282, chance = 5 }, -- giant shimmering pearl (brown)
		{ "wooden spellbook", chance = 4.5 },
		{ "broken key ring", chance = 4 },
		{ "crystalline armor", chance = 3.12 },
		{ "elven mail", chance = 3 },
		{ "silver token", chance = 2.5 },
		{ "elven legs", chance = 1.68 },
		{ "gold token", chance = 1.532 },
		{ "boots of haste", chance = 0.721 },
		{ "blood of the mountain", chance = 0.585 },
		{ "cobra crown", chance = 0.4 },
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
