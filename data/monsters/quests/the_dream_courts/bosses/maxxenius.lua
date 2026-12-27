monster("Maxxenius", {
	description = "Maxxenius",
	health = 320000, experience = 55000, speed = 125,
	outfit = { look = 1142 },
	corpse = 30151,
	reward_boss = true,

	boss = { number = 1697, rank = "nemesis" },

	events = { "dreamCourtsDeath" },

	loot = {
		{ 23529, chance = 14.29 }, -- ring of blue plasma
		{ 23529, chance = 3.57 }, -- ring of blue plasma
		{ 23531, chance = 10.71 }, -- ring of green plasma
		{ 23533, chance = 14.29 }, -- ring of red plasma
		{ 23533, chance = 7.14 }, -- ring of red plasma
		{ 23542, chance = 14.29 }, -- collar of blue plasma
		{ 23542, chance = 3.57 }, -- collar of blue plasma
		{ 23543, chance = 10.71 }, -- collar of green plasma
		{ 23544, chance = 17.86 }, -- collar of red plasma
		{ 3039, chance = 28.57 }, -- red gem
		{ "abyss hammer", chance = 3.57 },
		{ "berserk potion", chance = 28.57, count = 19 },
		{ "blue gem", chance = 10.71 },
		{ "bullseye potion", chance = 10.71 },
		{ "chaos mace", chance = 7.14 },
		{ "crystal coin", chance = 14.29, count = 3 },
		{ "energized limb", chance = 3.57 },
		{ "energy bar", chance = 82.14 },
		{ "giant ruby", chance = 17.86 },
		{ 282, chance = 21.43 }, -- giant shimmering pearl
		{ "gold ingot", chance = 14.29 },
		{ "gold token", chance = 60.71 },
		{ "green gem", chance = 28.57 },
		{ "huge chunk of crude iron", chance = 42.86 },
		{ "magic sulphur", chance = 3.57 },
		{ "mastermind potion", chance = 42.86, count = 6 },
		{ 49271, chance = 42.86, count = 6 }, -- transcendence potion
		{ "maxxenius head", chance = 7.14 },
		{ "mysterious remains", chance = 85.71 },
		{ "ornate locket", chance = 14.29 },
		{ "piggy bank", chance = 89.29 },
		{ "platinum coin", count = 6 },
		{ "pomegranate", chance = 21.43 },
		{ "ring of the sky", chance = 7.14 },
		{ "royal star", chance = 57.14, count = 194 },
		{ "silver token", chance = 96.43, count = 3 },
		{ "skull staff", chance = 21.43 },
		{ "soul stone", chance = 14.29 },
		{ "supreme health potion", chance = 85.71, count = 32 },
		{ "ultimate mana potion", chance = 42.86, count = 14 },
		{ "ultimate spirit potion", chance = 64.29, count = 20 },
		{ "violet gem", chance = 3.57 },
		{ "yellow gem", chance = 50, count = 2 },
	},

	resists = { physical = 5, energy = 100, ice = 15, death = 20 },
	absorbs = { energy = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 500, 1000 } },
		{ "energy beam", damage = { 500, 1200 }, chance = 10 },
		{ "energy wave", damage = { 500, 1200 }, chance = 10 },
	},

	armor = 60, defense = 60,
})
