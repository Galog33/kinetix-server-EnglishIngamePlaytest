monster("Lord Azaram", {
	description = "Lord Azaram",
	health = 300000, experience = 55000, speed = 125,
	outfit = { look = 1223, head = 19, body = 2, legs = 94, feet = 81, addons = 3 },
	race = "venom",
	corpse = 31599,
	reward_boss = true,

	boss = { number = 1756, rank = "archfoe" },

	prefers = { nearest = 100 },

	loot = {
		{ "platinum coin", count = 5 },
		{ "crystal coin", chance = 50, count = 2 },
		{ "supreme health potion", chance = 35, count = 6 },
		{ "ultimate mana potion", chance = 32, count = 20 },
		{ "ultimate spirit potion", chance = 32, count = 20 },
		{ "mastermind potion", chance = 21.4, count = { 10, 10 } },
		{ "green gem", chance = 20.4, count = 2 },
		{ "gold ingot", chance = 16.5 },
		{ "knight armor", chance = 15 },
		{ "bullseye potion", chance = 12, count = 10 },
		{ "berserk potion", chance = 12, count = 10 },
		{ 3039, chance = 12, count = 2 }, -- red gem
		{ "blue gem", chance = 12, count = 2 },
		{ "lightning headband", chance = 10.4 },
		{ "violet gem", chance = 10 },
		{ "yellow gem", chance = 10 },
		{ "silver token", chance = 9.5, count = 2 },
		{ "piece of hell steel", chance = 9, count = 4 },
		{ "haunted blade", chance = 9 },
		{ "giant sapphire", chance = 7 },
		{ 23529, chance = 6.96 }, -- ring of blue plasma
		{ "rotten heart", chance = 6.09 },
		{ "young lich worm", chance = 5.8 },
		{ "ancient liche bone", chance = 5.2 },
		{ 23542, chance = 5.2 }, -- collar of blue plasma
		{ 23544, chance = 5.2 }, -- collar of red plasma
		{ 23543, chance = 5.2 }, -- collar of green plasma
		{ 23531, chance = 5 }, -- ring of green plasma
		{ 23533, chance = 5 }, -- ring of red plasma
		{ "huge chunk of crude iron", chance = 4.5 },
		{ "embrace of nature", chance = 1.94 },
		{ "giant ruby", chance = 1.9 },
		{ "bear skin", chance = 1.6 },
		{ "noble cape", chance = 1.5 },
		{ "giant emerald", chance = 1.27 },
		{ "terra helmet", chance = 0.72 },
		{ "final judgement", chance = 0.41 },
	},

	resists = { energy = 5, earth = 100, fire = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1000 }, effect = "blood" },
		{ "lord azaram wave", damage = { 360, 900 }, every = 3.5, chance = 50 },
		{ element = "earth", damage = { 500, 1200 }, every = 2.7, chance = 20, length = 7, effect = "stones" },
	},

	armor = 78, defense = 25,

	summons = {
		most = 5,
		{ "Condensed Sins", chance = 50 },
	},
})
