monster("The Nightmare Beast", {
	description = "The Nightmare Beast",
	health = 850000, experience = 75000, speed = 125,
	outfit = { look = 1144 },
	corpse = 30159,
	reward_boss = true,

	boss = { number = 1718, rank = "archfoe" },

	events = { "dreamCourtsDeath" },

	loot = {
		{ 23542, chance = 6.45 }, -- collar of blue plasma
		{ 23529, chance = 3.23 }, -- ring of blue plasma
		{ 23531, chance = 16.129 }, -- ring of green plasma
		{ 23533, chance = 9.68 }, -- ring of red plasma
		{ 23543, chance = 9.68 }, -- collar of green plasma
		{ 23544, chance = 12.9 }, -- collar of red plasma
		{ 30342, chance = 2.83 }, -- enchanted sleep shawl
		{ 3039, chance = 41.94, count = 2 }, -- red gem
		{ "abyss hammer", chance = 2.83 },
		{ 3341, chance = 3.13 }, -- arcane staff
		{ "beast's nightmare-cushion", chance = 3.77 },
		{ "berserk potion", chance = 16.129, count = 9 },
		{ "blue gem", chance = 6.45 },
		{ "bullseye potion", chance = 32.259, count = 19 },
		{ "chaos mace", chance = 10.38 },
		{ "crystal coin", chance = 22.58, count = 3 },
		{ "dark whispers", chance = 3.23 },
		{ "dragon figurine", chance = 7.55 },
		{ "energy bar", chance = 91.51 },
		{ "giant emerald", chance = 1.89 },
		{ "giant ruby", chance = 6.45 },
		{ "giant sapphire", chance = 2.83 },
		{ 282, chance = 9.68 }, -- giant shimmering pearl
		{ "gold ingot", chance = 16.129 },
		{ "gold token", chance = 64.15 },
		{ "green gem", chance = 19.35 },
		{ "huge chunk of crude iron", chance = 38.71 },
		{ "ice shield", chance = 9.68 },
		{ "magic sulphur", chance = 8.49 },
		{ "mastermind potion", chance = 12.9, count = 18 },
		{ "mysterious remains", chance = 93.4 },
		{ 49271, chance = 12.9, count = 18 }, -- transcendence potion
		{ "piggy bank" },
		{ "piggy bank", chance = 94.34 },
		{ "platinum coin", count = 9 },
		{ "purple tendril lantern", chance = 6.6 },
		{ "ring of the sky", chance = 4.72 },
		{ "royal star", chance = 48.39, count = 193 },
		{ "silver token", chance = 98.11, count = 4 },
		{ "skull staff", chance = 12.9 },
		{ "soul stone", chance = 4.72 },
		{ "supreme health potion", chance = 58.06, count = 29 },
		{ "turquoise tendril lantern", chance = 7.55 },
		{ "dark vision bandana", chance = 4.35 },
		{ "ultimate mana potion", chance = 64.519, count = 29 },
		{ "ultimate spirit potion", chance = 58.06, count = 24 },
		{ "violet gem", chance = 6.45 },
		{ "yellow gem", chance = 45.16, count = 2 },
	},

	resists = { physical = 20, fire = 35, holy = 15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ element = "physical", damage = { 1000, 3500 } }, -- basic attack (1000-3500)
		{ "death beam", damage = { 1000, 2100 }, chance = 25 }, -- -_death_beam(1000-2100)
		{ "big death wave", damage = { 1000, 2000 }, chance = 25 }, -- -_death_wave(1000-2000)
		{ element = "death", damage = { 700, 1000 }, chance = 25, radius = 5, effect = "death area" }, -- -_great_death_bomb(700-1000)
	},

	armor = 160, defense = 160,
})
