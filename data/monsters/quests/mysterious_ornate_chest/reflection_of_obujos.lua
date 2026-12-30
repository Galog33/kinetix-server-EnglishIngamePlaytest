monster("Reflection of Obujos", {
	health = 35000, experience = 20000, speed = 135,
	outfit = { look = 445 },
	corpse = 13797,
	reward_boss = true,

	retarget = { every = 2, chance = 4 },

	loot = {
		{ 13998 }, -- depth scutum
		{ "eye of a deepling", chance = 5.4 }, -- ASSUMED(15.40): the chance
		{ 281, chance = 5.3 }, -- giant shimmering pearl. ASSUMED(15.40): the chance
		{ 13991, chance = 1.285 }, -- deepling axe
		{ 13999, chance = 1.285, unique = true }, -- ornate legs
		{ "obujos' shell", chance = 0.3 }, -- ASSUMED(15.40): the chance
	},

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
		{ heals = { 1000, 2100 }, every = 1, chance = 15, effect = "blue magic" },
	},
})
