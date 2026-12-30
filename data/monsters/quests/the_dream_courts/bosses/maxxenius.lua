monster("Maxxenius", {
	description = "Maxxenius",
	health = 320000, experience = 55000, speed = 125,
	outfit = { look = 1142, addons = 2 },
	corpse = 30151,
	reward_boss = true,

	boss = { number = 1697, rank = "nemesis" },

	loot = {
		{ "platinum coin", count = 6 },
		{ "silver token", chance = 96.43, count = 3 },
		{ "piggy bank", chance = 89.29 },
		{ "mysterious remains", chance = 85.71 },
		{ "supreme health potion", chance = 85.71, count = 32 },
		{ "energy bar", chance = 82.14 },
		{ "ultimate spirit potion", chance = 64.29, count = 20 },
		{ "gold token", chance = 60.71 },
		{ "royal star", chance = 57.14, count = 194 },
		{ "yellow gem", chance = 50, count = 2 },
		{ "huge chunk of crude iron", chance = 42.86 },
		{ "mastermind potion", chance = 42.86, count = 6 },
		{ 49271, chance = 42.86, count = 6 }, -- transcendence potion
		{ "ultimate mana potion", chance = 42.86, count = 14 },
		{ 3039, chance = 28.57 }, -- red gem
		{ "berserk potion", chance = 28.57, count = 19 },
		{ "green gem", chance = 28.57 },
		{ 282, chance = 21.43 }, -- giant shimmering pearl
		{ "pomegranate", chance = 21.43 },
		{ "skull staff", chance = 21.43 },
		{ 23544, chance = 17.86 }, -- collar of red plasma
		{ "giant ruby", chance = 17.86 },
		{ 23529, chance = 14.29 }, -- ring of blue plasma
		{ 23533, chance = 14.29 }, -- ring of red plasma
		{ 23542, chance = 14.29 }, -- collar of blue plasma
		{ "crystal coin", chance = 14.29, count = 3 },
		{ "gold ingot", chance = 14.29 },
		{ "ornate locket", chance = 14.29 },
		{ "soul stone", chance = 14.29 },
		{ 23531, chance = 10.71 }, -- ring of green plasma
		{ 23543, chance = 10.71 }, -- collar of green plasma
		{ "blue gem", chance = 10.71 },
		{ "bullseye potion", chance = 10.71 },
		{ "purple tendril lantern", chance = 7.9 }, -- ASSUMED(15.40): the chance
		{ 23533, chance = 7.14 }, -- ring of red plasma
		{ "chaos mace", chance = 7.14 },
		{ "maxxenius head", chance = 7.14 },
		{ "ring of the sky", chance = 7.14 },
		{ 29426, chance = 3.7 }, -- brain in a jar
		{ 23529, chance = 3.57 }, -- ring of blue plasma
		{ 23542, chance = 3.57 }, -- collar of blue plasma
		{ "abyss hammer", chance = 3.57 },
		{ "energized limb", chance = 3.57 },
		{ "magic sulphur", chance = 3.57 },
		{ "violet gem", chance = 3.57 },
		{ 3341, chance = 1.43 }, -- arcane staff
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
