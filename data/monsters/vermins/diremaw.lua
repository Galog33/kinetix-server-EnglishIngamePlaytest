monster("Diremaw", {
	health = 3600, experience = 2770, speed = 150,
	outfit = { look = 1034 },
	corpse = 27494,

	bestiary = {
		number = 1532, class = "vermin", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Gnome Deep Hub north and south tasking areas, Warzone 6",
	},

	retarget = { every = 5, chance = 10 },

	says = { "clic clic clic", "uuaarrrrrrrrr" },

	loot = {
		{ "ham", chance = 40.08 },
		{ "diremaw brainpan", chance = 24.12 },
		{ "poisonous slime", chance = 11.93 },
		{ "blue crystal shard", chance = 9.66 },
		{ "diremaw legs", chance = 9.65 },
		{ "onyx chip", chance = 8.56, count = 3 },
		{ "violet crystal shard", chance = 8.18 },
		{ "green crystal shard", chance = 8.03 },
		{ "small emerald", chance = 5.08, count = 2 },
		{ 281, chance = 3.1 }, -- giant shimmering pearl (green)
		{ "gold ingot", chance = 2.97 },
		{ "small enchanted emerald", chance = 2.94, count = 2 },
		{ "suspicious device", chance = 1.63 },
		{ "mycological bow", chance = 0.2 },
		{ "mushroom backpack", chance = 0.101 },
	},

	resists = { earth = 20, ice = -20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ element = "earth", damage = { 150, 200 }, chance = 25, range = 7, effect = "poison area", missile = "poison" },
		{ element = "earth", damage = { 150, 250 }, chance = 25, range = 7, radius = 4, effect = "poff", missile = "poison", aim = "target" },
		-- poison
		{ over_time = { condition = "poison", total = { 200, 310 }, every = 2 }, chance = 21, radius = 4, effect = "green rings" },
	},

	armor = 71, defense = 5, mitigation = 3.08,
})
