monster("Obujos", {
	description = "Obujos",
	health = 35000, experience = 20000, speed = 280,
	outfit = { look = 445 },
	corpse = 13800,
	reward_boss = true,

	boss = { number = 774, rank = "bane" },

	retarget = { every = 2, chance = 50 },
	flees_below = 60, steady = 95,
	events = { "DeeplingBossDeath" },

	shouts = { "QJELL KEJH!!", "JN OBU!!" },

	loot = {
		{ "deepling axe", chance = 1.3 },
		{ "depth scutum", chance = 1.185 },
		{ "ornate legs", chance = 0.7, unique = true },
	},

	resists = { physical = 25, energy = 15, earth = 100, fire = 60, ice = 20, death = 60 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1200 }, over_time = { condition = "poison", total = 360, every = 4 } },
		{ element = "death", damage = { 200, 800 }, every = 3, chance = 23, range = 7, radius = 7, effect = "death area", missile = "sudden death", aim = "target" },
		{ element = "mana drain", damage = { 200, 600 }, every = 3.5, chance = 20, range = 7, radius = 6, effect = "big clouds", missile = "sudden death", aim = "target" },
		{ element = "earth", damage = { 200, 800 }, chance = 25, range = 7, radius = 1, effect = "green rings", missile = "poison arrow", aim = "target" },
		{ element = "ice", damage = { 600, 1300 }, every = 1.2, chance = 7, length = 8, spread = 3, effect = "giant ice" },
		{ element = "life drain", damage = { 600, 1600 }, chance = 14, length = 8, spread = 3, effect = "ice tornado" },
	},

	armor = 40, defense = 40,
	defenses = {
		{ heals = { 800, 2200 }, every = 1, chance = 15, effect = "blue magic" },
	},
})
