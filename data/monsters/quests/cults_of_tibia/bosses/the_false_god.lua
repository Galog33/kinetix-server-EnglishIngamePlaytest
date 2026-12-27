monster("The False God", {
	description = "The False God",
	health = 300000, experience = 50000, speed = 115,
	outfit = { look = 984 },
	corpse = 22495,
	reward_boss = true, pushes_creatures = false,

	boss = { number = 1409, rank = "archfoe" },

	retarget = { every = 5, chance = 30 },
	steady = 95,
	events = { "CultsOfTibiaBossDeath" },

	shouts = { "CREEEAK!" },

	loot = {
		{ 282, chance = 26.9 }, -- giant shimmering pearl (brown)
		{ "magic sulphur", chance = 18.92 },
		{ "mino shield", chance = 17.62 },
		{ "silver token", chance = 1.732 },
		{ "gold token", chance = 1.532 },
		{ "gold coin", count = 200 },
		{ "platinum coin", chance = 29.84, count = 30 },
		{ "piece of hell steel", chance = 12.37, count = 9 },
		{ "red piece of cloth", chance = 16.37, count = 6 },
		{ "yellow gem", chance = 29.46 },
		{ "blue gem", chance = 21.892 },
		{ "underworld rod", chance = 117.27 },
		{ "war axe", chance = 127.27 },
		{ "pair of iron fists", chance = 9.51 },
		{ "mysterious remains" },
		{ "small diamond", chance = 12.76, count = 10 },
		{ "small amethyst", chance = 14.7, count = 10 },
		{ "small topaz", chance = 11.52, count = 10 },
		{ "small sapphire", chance = 13.79, count = 10 },
		{ "small emerald", chance = 14.7, count = 10 },
		{ "small amethyst", chance = 12.259, count = 10 },
		{ "energy bar", chance = 16.872, count = 3 },
		{ "ultimate health potion", chance = 27.652, count = 10 },
		{ "great mana potion", chance = 33.721, count = 10 },
		{ "great spirit potion", chance = 25.69, count = 5 },
		{ "piece of royal steel", chance = 15.89 },
		{ "execowtioner axe", chance = 7.89 },
		{ "maimer", chance = 1.89 },
		{ "ornate mace", chance = 7.89 },
		{ "velvet mantle", chance = 1.89 },
		{ "iron ore", chance = 14.542 },
		{ "giant sword", chance = 16.892 },
	},

	resists = { physical = 10, energy = 10, fire = 10, death = 50 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 400 } },
		{ element = "earth", damage = { 0, 500 }, chance = 20, range = 4, radius = 4, effect = "stones", aim = "target" },
		{ slows = { by = 0.65, lasts = 5 }, chance = 20, radius = 5, effect = "red magic" },
	},

	armor = 30, defense = 30,
})
