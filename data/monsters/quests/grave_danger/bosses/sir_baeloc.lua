monster("Sir Baeloc", {
	description = "Sir Baeloc",
	health = 75000, experience = 55000, speed = 125,
	outfit = { look = 1222, head = 57, body = 81, legs = 3, feet = 93, addons = 1 },
	race = "venom",
	corpse = 31599,
	reward_boss = true,

	boss = { number = 1755, rank = "archfoe" },

	prefers = { nearest = 100 },
	events = { "BossHealthCheck" },

	loot = {
		{ "platinum coin", count = 5 },
		{ "crystal coin", chance = 50, count = 2 },
		{ "silver token", chance = 40, count = 3 },
		{ "supreme health potion", chance = 35, count = 6 },
		{ "ultimate mana potion", chance = 32, count = 20 },
		{ "ultimate spirit potion", chance = 32, count = 20 },
		{ "mastermind potion", chance = 12, count = 10 },
		{ "berserk potion", chance = 12, count = 10 },
		{ "piece of draconian steel", chance = 9, count = 4 },
		{ 3039, chance = 12 }, -- red gem
		{ 23542, chance = 5.2 }, -- collar of blue plasma
		{ 23544, chance = 5.2 }, -- collar of red plasma
		{ "knight legs", chance = 11 },
		{ "gold ingot", chance = 10 },
		{ "violet gem", chance = 10 },
		{ "yellow gem", chance = 10 },
		{ 23529, chance = 5 }, -- ring of blue plasma
		{ 23533, chance = 5 }, -- ring of red plasma
		{ "skull staff", chance = 9 },
		{ "young lich worm", chance = 5.8 },
		{ "embrace of nature", chance = 1.4 },
		{ 31592, chance = 1.8 }, -- signet ring
		{ "terra helmet", chance = 0.75 },
		{ "final judgement", chance = 0.45 },
	},

	resists = { earth = 70, fire = -10, ice = 35, holy = -10 },
	immune = { "paralysis", "invisibility" },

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
		{ "Retainer of Baeloc", chance = 20 },
	},
})
