monster("Earl Osam", {
	description = "Earl Osam",
	-- ASSUMED(15.40): as much as the other lich knights.
	health = 300000, experience = 55000, speed = 125,
	outfit = { look = 1223, head = 113, legs = 79, feet = 95 },
	race = "venom",
	corpse = 31599,
	reward_boss = true,

	boss = { number = 1757, rank = "archfoe" },

	prefers = { nearest = 100 },

	says = { "I ... will ... get ... you ... all!", "I ... will ... rise ... again!" },

	loot = {
		{ "platinum coin", count = 5 },
		{ "crystal coin", chance = 50, count = 2 },
		{ "yellow gem", chance = 37.2, count = 2 },
		{ "supreme health potion", chance = 35, count = 6 },
		{ "ultimate mana potion", chance = 32, count = 20 },
		{ "ultimate spirit potion", chance = 32, count = 20 },
		{ "blue gem", chance = 23.4 },
		{ "piece of hell steel", chance = 18.6, count = { 4, 4 } },
		{ "green gem", chance = 18.6, count = 2 },
		{ 23543, chance = 14.9 }, -- collar of green plasma
		{ "glacier mask", chance = 14.4 },
		{ "bullseye potion", chance = 12, count = 10 },
		{ "mastermind potion", chance = 12, count = 10 },
		{ "berserk potion", chance = 12, count = 10 },
		{ 49271, chance = 12, count = 10 }, -- transcendence potion
		{ 3039, chance = 12, count = 2 }, -- red gem
		{ "warrior helmet", chance = 11 },
		{ "gold ingot", chance = 10 },
		{ "silver token", chance = 9.5, count = 2 },
		{ "piece of draconian steel", chance = 9, count = 3 },
		{ "violet gem", chance = 8.51 },
		{ "guardian axe", chance = 6.4 },
		{ 23531, chance = 6.38 }, -- ring of green plasma
		{ "young lich worm", chance = 5.8 },
		{ "ancient liche bone", chance = 5.61 },
		{ 23542, chance = 5.2 }, -- collar of blue plasma
		{ 23544, chance = 5.2 }, -- collar of red plasma
		{ 23529, chance = 5 }, -- ring of blue plasma
		{ 23533, chance = 5 }, -- ring of red plasma
		{ "giant emerald", chance = 2.93 },
		{ "giant sapphire", chance = 2.44 },
		{ "rotten heart", chance = 1.7 },
		{ "embrace of nature", chance = 1.6 },
		{ "bear skin", chance = 1.3 },
		{ "token of love", chance = 1.2 },
		{ "terra helmet", chance = 0.73 },
		{ "final judgement", chance = 0.44 },
	},

	resists = { energy = -5, earth = 50, fire = -10, ice = 50, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1000 }, effect = "blood" },
		{ element = "ice", damage = { 400, 1000 }, chance = 15, length = 7, effect = "ice attack" },
		{ "ice chain", damage = { 260, 360 }, every = 2.5, chance = 25, range = 3 },
		{ element = "earth", damage = { 400, 1000 }, every = 3.5, chance = 37, length = 7, spread = 2, effect = "poison area" },
	},

	armor = 78, defense = 25,
	defenses = {
		{ heals = { 350, 550 }, chance = 35, effect = "blue magic" },
	},

	summons = {
		most = 4,
		{ "Frozen Soul", chance = 50 },
	},
})
