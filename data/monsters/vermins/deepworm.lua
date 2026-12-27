monster("Deepworm", {
	health = 3500, experience = 2520, speed = 102,
	outfit = { look = 1033 },
	corpse = 27545,

	bestiary = {
		number = 1531, class = "vermin", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Gnome Deep Hub",
	},

	retarget = { every = 5, chance = 10 },
	avoids = { "fire" },
	events = { "WarzoneWormDeath" },

	loot = {
		{ "deepworm jaws", chance = 24.01 },
		{ 3052, chance = 7.32 }, -- life ring
		{ "meat", chance = 19.66, count = 4 },
		{ "ham", chance = 19.66, count = 4 },
		{ "wood mushroom", chance = 22.28 },
		{ "dark mushroom", chance = 14.96 },
		{ "green mushroom", chance = 18.52 },
		{ "green crystal shard", chance = 5.36 },
		{ 27593, chance = 13.21, count = 2 }, -- deepworm spike roots
		{ "deepworm spikes", chance = 9.88 },
		{ "small enchanted amethyst", chance = 3.43, count = 2 },
		{ "terra amulet", chance = 5.06 },
		{ "springsprout rod", chance = 1.12 },
		{ "sacred tree amulet", chance = 2.39 },
		{ 281, chance = 0.86 }, -- giant shimmering pearl (green)
		{ "suspicious device", chance = 0.53 },
	},

	resists = { earth = 20, fire = -20 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 300 } },
		{ element = "earth", damage = { 190, 300 }, chance = 15, range = 7, length = 6, spread = 2, effect = "poison area" },
		{ element = "earth", damage = { 200, 400 }, chance = 15, length = 3, spread = 3, effect = "poison area" },
	},

	armor = 73, defense = 5, mitigation = 1.88,
})
