monster("Alptramun", {
	description = "Alptramun",
	health = 320000, experience = 55000, speed = 125,
	outfit = { look = 1143, addons = 2 },
	corpse = 30155,
	reward_boss = true,

	boss = { number = 1698, rank = "nemesis" },

	loot = {
		{ "platinum coin", count = 7 },
		{ "silver token", count = 5 },
		{ "energy bar", chance = 92.5 },
		{ "mysterious remains", chance = 92.5 },
		{ "piggy bank", chance = 92.5 },
		{ "ultimate spirit potion", chance = 80, count = 24 },
		{ "gold token", chance = 75, count = 2 },
		{ "mastermind potion", chance = 60, count = 11 },
		{ "royal star", chance = 60, count = 194 },
		{ "supreme health potion", chance = 60, count = 24 },
		{ "ultimate mana potion", chance = 52.5, count = 20 },
		{ "huge chunk of crude iron", chance = 37.5 },
		{ "skull staff", chance = 32.5 },
		{ "yellow gem", chance = 32.5, count = 2 },
		{ 3039, chance = 27.5, count = 2 }, -- red gem
		{ "pomegranate", chance = 22.5 },
		{ 23542, chance = 20 }, -- collar of blue plasma
		{ "blue gem", chance = 20, count = 2 },
		{ "crystal coin", chance = 20 },
		{ "gold ingot", chance = 20 },
		{ "green gem", chance = 20, count = 2 },
		{ "violet gem", chance = 17.5 },
		{ 23543, chance = 15 }, -- collar of green plasma
		{ "berserk potion", chance = 12.5 },
		{ "bullseye potion", chance = 12.5 },
		{ 23542, chance = 10 }, -- collar of blue plasma
		{ "chaos mace", chance = 10 },
		{ "dream shroud", chance = 10 },
		{ 23531, chance = 8.33 }, -- ring of green plasma
		{ 23529, chance = 7.5 }, -- ring of blue plasma
		{ 23533, chance = 7.5 }, -- ring of red plasma
		{ "alptramun's toothbrush", chance = 7.5 },
		{ "crunor idol", chance = 7.5 },
		{ 282, chance = 7.5 }, -- giant shimmering pearl
		{ "magic sulphur", chance = 7.5 },
		{ 23544, chance = 5.65 }, -- collar of red plasma
		{ "pair of dreamwalkers", chance = 5 },
		{ "ring of the sky", chance = 5 },
		{ "soul stone", chance = 5 },
		{ "abyss hammer", chance = 2.5 },
		{ "giant ruby", chance = 2.5 },
		{ "purple tendril lantern", chance = 2.5 },
		{ 3341, chance = 1.61 }, -- arcane staff
	},

	resists = { energy = 5, ice = 20, death = 100 },
	absorbs = { death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 200, 1000 } },
		{ element = "death", damage = { 700, 2000 }, chance = 15, range = 7, length = 6, effect = "poison hit", missile = "poison" },
		{ element = "death", damage = { 400, 700 }, chance = 15, range = 3, length = 6, effect = "death area" },
		{ element = "fire", damage = { 200, 500 }, chance = 15, range = 3, length = 6, effect = "burning" },
		{ "stone shower rune", damage = { 230, 450 }, chance = 10, range = 7 },
	},

	armor = 60, defense = 60,
	defenses = {
		{ invisible = 6, chance = 15, effect = "blue magic" },
	},
})
