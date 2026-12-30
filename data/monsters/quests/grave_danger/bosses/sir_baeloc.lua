monster("Sir Baeloc", {
	description = "Sir Baeloc",
	health = 150000, experience = 55000, speed = 125,
	outfit = { look = 1222, head = 57, body = 81, legs = 3, feet = 93, addons = 1 },
	race = "venom",
	corpse = 31599,
	reward_boss = true,

	boss = { number = 1755, rank = "archfoe" },

	prefers = { nearest = 100 },

	loot = {
		{ "platinum coin", count = 5 },
		{ "crystal coin", chance = 50, count = 2 },
		{ "silver token", chance = 40, count = 3 },
		{ "supreme health potion", chance = 35, count = 6 },
		{ "ultimate mana potion", chance = 32, count = 20 },
		{ "ultimate spirit potion", chance = 32, count = 20 },
		{ "bullseye potion", chance = 23.1, count = { 10, 10 } },
		{ "blue gem", chance = 20.4 },
		{ "piece of hell steel", chance = 20.4, count = { 4, 4 } },
		{ "piece of royal steel", chance = 17.6 },
		{ "green gem", chance = 15.7 },
		{ 23543, chance = 13 }, -- collar of green plasma
		{ "mastermind potion", chance = 12, count = 10 },
		{ "berserk potion", chance = 12, count = 10 },
		{ 3039, chance = 12 }, -- red gem
		{ "knight legs", chance = 11 },
		{ "gold ingot", chance = 10 },
		{ "violet gem", chance = 10 },
		{ "yellow gem", chance = 10 },
		{ "magma monocle", chance = 9.26 },
		{ "piece of draconian steel", chance = 9, count = 4 },
		{ "skull staff", chance = 9 },
		{ "ancient liche bone", chance = 6.03 },
		{ "young lich worm", chance = 5.8 },
		{ 23531, chance = 5.67 }, -- ring of green plasma
		{ 23542, chance = 5.2 }, -- collar of blue plasma
		{ 23544, chance = 5.2 }, -- collar of red plasma
		{ 23529, chance = 5 }, -- ring of blue plasma
		{ 23533, chance = 5 }, -- ring of red plasma
		{ "rotten heart", chance = 4.26 },
		{ "giant sapphire", chance = 3.86 },
		{ "giant emerald", chance = 3.86 },
		{ "giant ruby", chance = 2.42 },
		{ 31592, chance = 1.8 }, -- signet ring
		{ "embrace of nature", chance = 1.4 },
		{ "bear skin", chance = 1.09 },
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
