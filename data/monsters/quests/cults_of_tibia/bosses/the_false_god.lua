monster("The False God", {
	description = "The False God",
	health = 300000, experience = 50000, speed = 115,
	outfit = { look = 984 },
	corpse = 22495,
	reward_boss = true, pushes_creatures = false,

	boss = { number = 1409, rank = "archfoe" },

	retarget = { every = 5, chance = 30 },
	steady = 95,

	shouts = { "CREEEAK!" },

	loot = {
		{ "war axe", chance = 127.27 },
		{ "underworld rod", chance = 117.27 },
		{ "necromantic rust" },
		{ "gold coin", count = 200 },
		{ "mysterious remains" },
		{ "great mana potion", chance = 33.721, count = 10 },
		{ "platinum coin", chance = 29.84, count = 30 },
		{ "yellow gem", chance = 29.46 },
		{ "ultimate health potion", chance = 27.652, count = 10 },
		{ 282, chance = 26.9 }, -- giant shimmering pearl (brown)
		{ "great spirit potion", chance = 25.69, count = 5 },
		{ 3039, chance = 23.8 }, -- red gem
		{ "green gem", chance = 22.2 },
		{ "blue gem", chance = 21.892 },
		{ "magic sulphur", chance = 18.92 },
		{ "mino shield", chance = 17.62 },
		{ "giant sword", chance = 16.892 },
		{ "energy bar", chance = 16.872, count = 3 },
		{ "red piece of cloth", chance = 16.37, count = 6 },
		{ "piece of draconian steel", chance = 15.9, count = 3 },
		{ "piece of royal steel", chance = 15.89 },
		{ "small amethyst", chance = 14.7, count = 10 },
		{ "small emerald", chance = 14.7, count = 10 },
		{ "iron ore", chance = 14.542 },
		{ "small sapphire", chance = 13.79, count = 10 },
		{ "small diamond", chance = 12.76, count = 10 },
		{ "piece of hell steel", chance = 12.37, count = 9 },
		{ "small amethyst", chance = 12.259, count = 10 },
		{ "small topaz", chance = 11.52, count = 10 },
		{ "huge chunk of crude iron", chance = 10.9 },
		{ "pair of iron fists", chance = 9.51 },
		{ "violet gem", chance = 7.94 },
		{ "execowtioner axe", chance = 7.89 },
		{ "ornate mace", chance = 7.89 },
		{ "maimer", chance = 1.89 },
		{ "velvet mantle", chance = 1.89 },
		{ "silver token", chance = 1.732 },
		{ "blood of the mountain", chance = 1.59 },
		{ "gold token", chance = 1.532 },
		{ "relic sword", chance = 0.77 }, -- ASSUMED(15.40): the chance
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
