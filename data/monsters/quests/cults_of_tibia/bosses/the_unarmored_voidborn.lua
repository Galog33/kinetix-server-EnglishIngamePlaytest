monster("The Unarmored Voidborn", {
	description = "The Unarmored Voidborn",
	health = 250000, experience = 15000, speed = 125,
	outfit = { look = 987 },
	race = "undead",
	corpse = 26133,
	reward_boss = true, pushes_creatures = false,

	boss = { number = 1406, rank = "archfoe" },

	retarget = { every = 5, chance = 50 },
	steady = 95,

	loot = {
		{ "gold coin", count = 200 },
		{ "mysterious remains" },
		{ "great mana potion", chance = 33.721, count = 10 },
		{ "platinum coin", chance = 29.84, count = 25 },
		{ "yellow gem", chance = 29.46 },
		{ "ultimate health potion", chance = 27.652, count = 10 },
		{ 282, chance = 26.9 }, -- giant shimmering pearl (brown)
		{ "great spirit potion", chance = 25.69, count = 5 },
		{ 3039, chance = 22 }, -- red gem
		{ "blue gem", chance = 21.892 },
		{ "gold ingot", chance = 21.2, count = 10 },
		{ "green gem", chance = 17.6 },
		{ "terra hood", chance = 16.892 },
		{ "energy bar", chance = 16.872, count = 3 },
		{ "piece of royal steel", chance = 15.89 },
		{ 23529, chance = 15.4 }, -- ring of blue plasma
		{ "small amethyst", chance = 14.7, count = 10 },
		{ "small emerald", chance = 14.7, count = 10 },
		{ 23533, chance = 14.542 }, -- ring of red plasma
		{ "small sapphire", chance = 13.79, count = 10 },
		{ 23542, chance = 12.798 }, -- collar of blue plasma
		{ "small diamond", chance = 12.76, count = 10 },
		{ "small amethyst", chance = 12.259, count = 10 },
		{ 23544, chance = 12.2 }, -- collar of red plasma
		{ 23531, chance = 12.1 }, -- ring of green plasma
		{ "small topaz", chance = 11.52, count = 10 },
		{ 23543, chance = 11 }, -- collar of green plasma
		{ "skull helmet", chance = 9.7 },
		{ "bonebreaker", chance = 9.51 },
		{ "magic sulphur", chance = 8.92, count = 10 },
		{ "berserker", chance = 8.92 },
		{ "metal bat", chance = 7.92 },
		{ "shadow sceptre", chance = 7.89 },
		{ "abyss hammer", chance = 7.62 },
		{ "skull fetish", chance = 7.27 },
		{ "terra legs", chance = 6.96 },
		{ "vile axe", chance = 2.97 },
		{ "silver token", chance = 2.732 },
		{ "gold token", chance = 1.532 },
		{ "heart of the mountain", chance = 1.1 },
	},

	resists = { physical = -100, energy = -100, earth = -100, fire = -100, ice = -100, holy = -100, death = -100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 550 } },
		{ element = "death", damage = { 0, 400 }, chance = 20, length = 7, spread = 5, effect = "small clouds" },
		{ element = "energy", damage = { 250, 440 }, chance = 30, radius = 5, effect = "energy hit" },
	},

	armor = 50, defense = 50,
})
