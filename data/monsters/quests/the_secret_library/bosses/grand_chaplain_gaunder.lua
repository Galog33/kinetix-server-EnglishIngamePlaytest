monster("Grand Chaplain Gaunder", {
	description = "Grand Chaplain Gaunder",
	health = 18000, experience = 14000, speed = 105,
	outfit = { look = 1071, head = 57, body = 96, legs = 23, feet = 105, addons = 1 },
	corpse = 28733,
	reward_boss = true,

	boss = { number = 1579, rank = "bane" },

	retarget = { every = 3, chance = 10 },
	prefers = { nearest = 100 },
	steady = 70,
	events = { "killingLibrary" },

	says = { "Witness the might of The Order of the Falcon!", "Suffer, for you are disobedient!" },

	loot = {
		{ "flask of demonic blood", chance = 50, count = 2 },
		{ "ham", chance = 50, count = 2 },
		{ "onyx arrow", chance = 35, count = 3 },
		{ "small diamond", chance = 30, count = 3 },
		{ "small emerald", chance = 30, count = 3 },
		{ "small enchanted amethyst", chance = 20, count = 3 },
		{ "damaged armor plates", chance = 2.35, count = 3 },
		{ 281, chance = 12 }, -- giant shimmering pearl (green)
		{ "knight armor", chance = 7 },
		{ "patch of fine cloth", chance = 1.8 },
		{ "spiked squelcher", chance = 3.2 },
		{ "titan axe", chance = 2.4 },
		{ "falcon battleaxe", chance = 0.2 },
		{ "falcon longsword", chance = 0.2 },
		{ "falcon mace", chance = 0.21 },
		{ "falcon plate", chance = 0.1 },
		{ "falcon shield", chance = 0.1 },
	},

	resists = { physical = 80, energy = 50, earth = 50, fire = 50, ice = 50, death = 50 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 150, 850 } },
		{ element = "life drain", damage = { 380, 890 }, every = 1.5, chance = 15, range = 4, radius = 4, effect = "poison hit" },
		{ element = "physical", damage = { 290, 720 }, chance = 20, range = 7, missile = "ethereal spear" },
		{ element = "holy", damage = { 300, 1000 }, every = 1.5, chance = 14, length = 8, effect = "blocked hit" },
		{ element = "life drain", damage = { 200, 700 }, every = 1, chance = 15, range = 5, radius = 3, effect = "small clouds" },
	},

	armor = 82, defense = 50,
	defenses = {
		{ heals = { 200, 550 }, chance = 20, effect = "blue magic" },
		{ hastens = { by = 0.22, lasts = 5 }, every = 1, chance = 10, effect = "poff" },
	},
})
