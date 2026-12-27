monster("Malofur Mangrinder", {
	description = "Malofur Mangrinder",
	health = 320000, experience = 55000, speed = 125,
	outfit = { look = 1120 },
	corpse = 30017,
	reward_boss = true,

	boss = { number = 1696, rank = "nemesis" },

	events = { "dreamCourtsDeath" },

	shouts = { "RAAAARGH! I'M MASHING YE TO DUST BOOM!", "BOOOM!", "BOOOOM!!!", "BOOOOOM!!!" },

	loot = {
		{ 23544, chance = 22.22 }, -- collar of red plasma
		{ 23529, chance = 13.89 }, --  ring of blue plasma
		{ 23531, chance = 8.33 }, -- ring of green plasma
		{ 23542, chance = 8.33 }, -- collar of blue plasma
		{ 23543, chance = 16.67 }, -- collar of green plasma
		{ 3039, chance = 47.22 }, -- red gem
		{ "berserk potion", chance = 20 },
		{ "blue gem", chance = 20 },
		{ "bullseye potion", chance = 20 },
		{ "chaos mace", chance = 8.33 },
		{ "crystal coin", chance = 25, count = 2 },
		{ "energy bar", chance = 88.89 },
		{ 282, chance = 8.33 }, -- giant shimmering pearl
		{ "gold ingot", chance = 22.22 },
		{ "gold token", chance = 60, count = 3 },
		{ "green gem", chance = 11.11 },
		{ "huge chunk of crude iron", chance = 40 },
		{ "magic sulphur", chance = 5.56 },
		{ "mastermind potion", chance = 22.22 },
		{ "mysterious remains", chance = 88.89 },
		{ "piggy bank", chance = 97.22 },
		{ "platinum coin", count = 8 },
		{ "pomegranate", chance = 16.67 },
		{ "resizer", chance = 2.78 },
		{ 23533, chance = 5.56 }, -- ring of red plasma
		{ "ring of the sky", chance = 2.78 },
		{ "royal star", chance = 52.78 },
		{ "silver token", chance = 91.67, count = 3 },
		{ "skull staff", chance = 8.33 },
		{ "soul stone", chance = 8.33 },
		{ "supreme health potion", chance = 80, count = 29 },
		{ "ultimate mana potion", chance = 55.56, count = 20 },
		{ "ultimate spirit potion", chance = 80, count = 13 },
		{ "violet gem", chance = 8.33 },
		{ "yellow gem", chance = 44.44, count = 2 },
	},

	resists = { energy = 5, fire = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ element = "physical", damage = { 400, 2500 } }, -- basic attack
		{ element = "physical", damage = { 400, 5500 }, chance = 10, radius = 4, effect = "groundshaker" }, -- groundshaker
	},

	armor = 60, defense = 60,
})
