monster("Sir Nictros", {
	description = "Sir Nictros",
	health = 150000, experience = 55000, speed = 125,
	outfit = { look = 1222, head = 101, body = 79, addons = 2 },
	race = "venom",
	corpse = 31599,

	boss = { number = 1754, rank = "archfoe" },

	prefers = { nearest = 100 },

	loot = {
		{ "death oyoroi", chance = 1 }, -- ASSUMED(15.40): the chance
	},

	resists = { energy = 5, earth = 80, fire = -10, ice = 35, holy = -10, death = 100 },
	immune = { "paralysis", "invisibility" },

	-- melee: 852, 505
	--death ring: 510,464, 487, 632, 210
	--physical beam: 370, 2233?, 2199?, 900
	--death strike: 230, 212, 231
	--weapon throw: 361, 625
	attacks = {
		{ "melee", damage = { 0, 900 }, effect = "blood" },
		{ element = "physical", damage = { 400, 1000 }, every = 3.1, chance = 37, length = 7, effect = "blood" },
		{ element = "physical", damage = { 350, 625 }, every = 2.5, chance = 35, range = 5, effect = "blood", missile = "whirling axe" },
		{ element = "death", damage = { 180, 250 }, every = 2.7, chance = 30, range = 1, effect = "death area", missile = "sudden death" },
		{ "boss lesser hex", every = 4, chance = 20, range = 7 },
	},

	armor = 78, defense = 25,
	defenses = {
		{ heals = { 350, 550 }, chance = 35, effect = "blue magic" },
	},

	summons = {
		most = 3,
		{ "Squire of Nictros", chance = 20 },
	},
})
