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

	says = { "Witness the might of The Order of the Falcon!", "Suffer, for you are disobedient!" },

	loot = {
		{ "small enchanted amethyst", chance = 100, count = 3 },
		{ "flask of demonic blood", chance = 50, count = 2 },
		{ "ham", chance = 50, count = 2 },
		{ "onyx arrow", chance = 35, count = 3 },
		{ "small diamond", chance = 30, count = 3 },
		{ "small emerald", chance = 30, count = 3 },
		{ 281, chance = 12 }, -- giant shimmering pearl (green)
		{ "knight armor", chance = 7 },
		{ "spiked squelcher", chance = 3.2 },
		{ "titan axe", chance = 2.4 },
		{ "damaged armor plates", chance = 2.35, count = 3 },
		{ "patch of fine cloth", chance = 1.8 },
		{ "falcon mace", chance = 0.21 },
		{ "falcon battleaxe", chance = 0.2 },
		{ "falcon longsword", chance = 0.2 },
		{ "falcon plate", chance = 0.1 },
		{ "falcon shield", chance = 0.1 },
		{ "mastermind shield", chance = 0.07 }, -- ASSUMED(15.40): the chance
		{ "demonbone amulet", chance = 0.07 }, -- ASSUMED(15.40): the chance
		{ "green gem", chance = 0.07 }, -- ASSUMED(15.40): the chance
		{ "falcon crest", chance = 0.07 }, -- ASSUMED(15.40): the chance
		{ "war axe", chance = 0.07 }, -- ASSUMED(15.40): the chance
		{ "golden armor", chance = 0.07 }, -- ASSUMED(15.40): the chance
		{ "small topaz", chance = 0.07 }, -- ASSUMED(15.40): the chance
		{ "heavy mace", chance = 0.07 }, -- ASSUMED(15.40): the chance
		{ 3481, chance = 0.07 }, -- closed trap. ASSUMED(15.40): the chance
		{ "small ruby", chance = 0.07 }, -- ASSUMED(15.40): the chance
		{ "violet gem", chance = 0.07 }, -- ASSUMED(15.40): the chance
		{ "small amethyst", chance = 0.07 }, -- ASSUMED(15.40): the chance
		{ "assassin star", chance = 0.07 }, -- ASSUMED(15.40): the chance
		{ "great health potion", chance = 0.07 }, -- ASSUMED(15.40): the chance
		{ "soul orb", chance = 0.07 }, -- ASSUMED(15.40): the chance
		{ "great mana potion", chance = 0.07 }, -- ASSUMED(15.40): the chance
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
