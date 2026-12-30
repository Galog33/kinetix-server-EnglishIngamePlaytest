monster("The Nightmare Beast", {
	description = "The Nightmare Beast",
	health = 850000, experience = 75000, speed = 125,
	outfit = { look = 1144, addons = 3 },
	corpse = 30159,
	reward_boss = true,

	boss = { number = 1718, rank = "archfoe" },

	loot = {
		{ "piggy bank" },
		{ "platinum coin", count = 9 },
		{ "silver token", chance = 98.11, count = 4 },
		{ "piggy bank", chance = 94.34 },
		{ "mysterious remains", chance = 93.4 },
		{ "energy bar", chance = 91.51 },
		{ "ultimate mana potion", chance = 64.519, count = 29 },
		{ "gold token", chance = 64.15 },
		{ "supreme health potion", chance = 58.06, count = 29 },
		{ "ultimate spirit potion", chance = 58.06, count = 24 },
		{ 3039, chance = 41.94, count = 2 }, -- red gem
		{ "huge chunk of crude iron", chance = 38.71 },
		{ "royal star", chance = 33.5, count = 193 },
		{ "yellow gem", chance = 31.1, count = 2 },
		{ "crystal coin", chance = 22.58, count = 3 },
		{ "green gem", chance = 19.35 },
		{ "blue gem", chance = 18.1 },
		{ 23531, chance = 16.129 }, -- ring of green plasma
		{ "berserk potion", chance = 16.129, count = 9 },
		{ "gold ingot", chance = 16.129 },
		{ "bullseye potion", chance = 15.4, count = 19 },
		{ 23544, chance = 12.9 }, -- collar of red plasma
		{ "mastermind potion", chance = 12.9, count = 18 },
		{ "skull staff", chance = 12.9 },
		{ "chaos mace", chance = 10.38 },
		{ 23533, chance = 9.68 }, -- ring of red plasma
		{ 23543, chance = 9.68 }, -- collar of green plasma
		{ 282, chance = 9.68 }, -- giant shimmering pearl
		{ "ice shield", chance = 9.68 },
		{ "magic sulphur", chance = 8.49 },
		{ "dragon figurine", chance = 7.55 },
		{ "turquoise tendril lantern", chance = 7.55 },
		{ "purple tendril lantern", chance = 6.6 },
		{ 23542, chance = 6.45 }, -- collar of blue plasma
		{ "giant ruby", chance = 6.45 },
		{ "violet gem", chance = 6.45 },
		{ "ring of the sky", chance = 4.72 },
		{ "soul stone", chance = 4.72 },
		{ "dark vision bandana", chance = 4.35 },
		{ "beast's nightmare-cushion", chance = 3.77 },
		{ 23529, chance = 3.23 }, -- ring of blue plasma
		{ "dark whispers", chance = 3.23 },
		{ 49271, chance = 3.15, count = 18 }, -- transcendence potion
		{ 3341, chance = 3.13 }, -- arcane staff
		{ 30342, chance = 2.83 }, -- enchanted sleep shawl
		{ "abyss hammer", chance = 2.83 },
		{ "giant sapphire", chance = 2.83 },
		{ "giant emerald", chance = 1.89 },
		{ "unicorn figurine", chance = 0.787 },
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
