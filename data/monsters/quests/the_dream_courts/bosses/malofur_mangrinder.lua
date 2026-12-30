monster("Malofur Mangrinder", {
	description = "Malofur Mangrinder",
	health = 320000, experience = 55000, speed = 125,
	outfit = { look = 1120, addons = 2 },
	corpse = 30017,
	reward_boss = true,

	boss = { number = 1696, rank = "nemesis" },

	shouts = { "RAAAARGH! I'M MASHING YE TO DUST BOOM!", "BOOOM!", "BOOOOM!!!", "BOOOOOM!!!" },

	loot = {
		{ "platinum coin", count = 8 },
		{ "piggy bank", chance = 97.22 },
		{ "silver token", chance = 91.67, count = 3 },
		{ "energy bar", chance = 88.89 },
		{ "mysterious remains", chance = 88.89 },
		{ "supreme health potion", chance = 80, count = 29 },
		{ "ultimate spirit potion", chance = 80, count = 13 },
		{ "gold token", chance = 60, count = 3 },
		{ "ultimate mana potion", chance = 55.56, count = 20 },
		{ "royal star", chance = 52.78 },
		{ 3039, chance = 47.22 }, -- red gem
		{ "yellow gem", chance = 44.44, count = 2 },
		{ "huge chunk of crude iron", chance = 40 },
		{ "crystal coin", chance = 25, count = 2 },
		{ 23544, chance = 22.22 }, -- collar of red plasma
		{ "gold ingot", chance = 22.22 },
		{ "mastermind potion", chance = 22.22 },
		{ "berserk potion", chance = 20 },
		{ "blue gem", chance = 20 },
		{ "bullseye potion", chance = 20 },
		{ 23543, chance = 16.67 }, -- collar of green plasma
		{ "pomegranate", chance = 16.67 },
		{ 23529, chance = 13.89 }, --  ring of blue plasma
		{ "green gem", chance = 11.11 },
		{ 23531, chance = 8.33 }, -- ring of green plasma
		{ 23542, chance = 8.33 }, -- collar of blue plasma
		{ "chaos mace", chance = 8.33 },
		{ 282, chance = 8.33 }, -- giant shimmering pearl
		{ "skull staff", chance = 8.33 },
		{ "soul stone", chance = 8.33 },
		{ "violet gem", chance = 8.33 },
		{ "shoulder plate", chance = 6.25 },
		{ "magic sulphur", chance = 5.56 },
		{ 23533, chance = 5.56 }, -- ring of red plasma
		{ "malofur's lunchbox", chance = 5.21 },
		{ "crunor idol", chance = 4.17 },
		{ "giant emerald", chance = 3.12 },
		{ "resizer", chance = 2.78 },
		{ "ring of the sky", chance = 2.78 },
		{ 3341, chance = 2.08 }, -- arcane staff
		{ "abyss hammer", chance = 2.08 },
	},

	resists = { energy = 5, fire = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ element = "physical", damage = { 400, 2500 } }, -- basic attack
	},

	armor = 60, defense = 60,
})
