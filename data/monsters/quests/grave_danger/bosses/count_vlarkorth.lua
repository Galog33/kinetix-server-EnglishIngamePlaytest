monster("Count Vlarkorth", {
	description = "Count Vlarkorth",
	health = 300000, experience = 55000, speed = 125,
	outfit = { look = 1221, head = 19, legs = 83, feet = 20, addons = 1 },
	race = "venom",
	corpse = 31599,
	reward_boss = true,

	boss = { number = 1753, rank = "archfoe" },

	prefers = { nearest = 100 },

	loot = {
		{ "platinum coin", count = 5 },
		{ "crystal coin", chance = 50, count = 2 },
		{ "supreme health potion", chance = 35, count = 6 },
		{ "ultimate mana potion", chance = 32, count = 20 },
		{ "ultimate spirit potion", chance = 32, count = 20 },
		{ "knight legs", chance = 30.3 },
		{ "berserk potion", chance = 16.5, count = { 10, 10 } },
		{ "bullseye potion", chance = 12, count = 10 },
		{ "mastermind potion", chance = 12, count = 10 },
		{ 49271, chance = 12, count = 10 }, -- transcendence potion
		{ "gold ingot", chance = 10 },
		{ "magma boots", chance = 9.62 },
		{ 23543, chance = 9.17 }, -- collar of green plasma
		{ "blue gem", chance = 9 },
		{ "violet gem", chance = 8.65 },
		{ "blue gem", chance = 8.5 },
		{ "yellow gem", chance = 8.5 },
		{ "green gem", chance = 8.2 },
		{ "silver token", chance = 8, count = 2 },
		{ 3039, chance = 8 }, -- red gem
		{ "skull staff", chance = 7 },
		{ "magic sulphur", chance = 6.5 },
		{ "ancient liche bone", chance = 6.09 },
		{ "young lich worm", chance = 5.5 },
		{ 23542, chance = 5.2 }, -- collar of blue plasma
		{ 23544, chance = 5.2 }, -- collar of red plasma
		{ 23529, chance = 5 }, -- ring of blue plasma
		{ 23533, chance = 5 }, -- ring of red plasma
		{ 23531, chance = 5 }, -- ring of green plasma
		{ "rotten heart", chance = 4.81 },
		{ "giant ruby", chance = 1.9 },
		{ "giant sapphire", chance = 1.8 },
		{ "giant emerald", chance = 1.7 },
		{ "bear skin", chance = 1.6 },
		{ "medal of valiance", chance = 1.2 },
		{ "embrace of nature", chance = 1.1 },
		{ "terra helmet", chance = 0.7 },
		{ "final judgement", chance = 0.4 },
	},

	resists = { energy = 5, fire = 5, death = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 800 }, effect = "blood" },
		{ element = "life drain", damage = { 250, 350 }, every = 2.3, chance = 20, range = 1, effect = "red magic" },
		{ element = "mana drain", damage = { 1, 250 }, chance = 20, length = 7, effect = "small clouds" },
		{ element = "fire", damage = { 500, 1500 }, every = 2.5, chance = 20, length = 7, effect = "burning" },
	},

	armor = 78, defense = 25,
	defenses = {
		{ heals = { 150, 350 }, chance = 14, effect = "blue magic" },
	},

	summons = {
		most = 4,
		{ "Soulless Minion", every = 5.5, chance = 70 },
	},
})
