monster("Plagueroot", {
	description = "Plagueroot",
	health = 320000, experience = 55000, speed = 85,
	outfit = { look = 1121, addons = 2 },
	race = "venom",
	corpse = 30022,
	reward_boss = true,

	boss = { number = 1695, rank = "nemesis" },

	loot = {
		{ "platinum coin", count = 5 },
		{ "silver token", count = 3 },
		{ "mysterious remains" },
		{ "huge chunk of crude iron" },
		{ "piggy bank" },
		{ "energy bar" },
		{ "royal star", chance = 80, count = 184 },
		{ "ultimate mana potion", chance = 80, count = 22 },
		{ "supreme health potion", chance = 60, count = 13 },
		{ "gold token", chance = 60, count = 3 },
		{ 3039, chance = 60 }, -- red gem
		{ "mastermind potion", chance = 40, count = 13 },
		{ "crunor idol", chance = 40 },
		{ "bullseye potion", chance = 20 },
		{ "ultimate spirit potion", chance = 20 },
		{ "berserk potion", chance = 20 },
		{ "gold ingot", chance = 20 },
		{ "violet gem", chance = 20 },
		{ "pomegranate", chance = 20 },
		{ "blue gem", chance = 20 },
		{ 282, chance = 20 }, -- giant shimmering pearl
		{ "plagueroot offshoot", chance = 20 },
		{ "skull staff", chance = 20 },
		{ "platinum coin" },
		{ "silver token", chance = 95.92, count = 5 },
		{ "piggy bank", chance = 93.88 },
		{ "mysterious remains", chance = 91.84 },
		{ "energy bar", chance = 87.76 },
		{ "gold token", chance = 61.22 },
		{ "ultimate spirit potion", chance = 59.18, count = 20 },
		{ "ultimate mana potion", chance = 57.14, count = 20 },
		{ "royal star", chance = 48.98 },
		{ "supreme health potion", chance = 46.94, count = 20 },
		{ "yellow gem", chance = 40.82, count = 2 },
		{ "huge chunk of crude iron", chance = 38.78 },
		{ "crystal coin", chance = 26.53, count = 3 },
		{ "mastermind potion", chance = 22.45 },
		{ "gold ingot", chance = 22.45 },
		{ "bullseye potion", chance = 20.41 },
		{ "berserk potion", chance = 16.329 },
		{ "skull staff", chance = 16.329 },
		{ "pomegranate", chance = 16.329 },
		{ 23542, chance = 14.29 }, -- collar of blue plasma
		{ "blue gem", chance = 12.24 },
		{ "green gem", chance = 12.24 },
		{ 23529, chance = 10.2 }, -- ring of blue plasma
		{ "violet gem", chance = 8.16, count = 2 },
		{ 23543, chance = 8.16 }, -- collar of green plasma
		{ 23544, chance = 8.16 }, -- collar of red plasma
		{ 23531, chance = 8.16 }, -- ring of green plasma
		{ 23533, chance = 6.12 }, -- ring of red plasma
		{ "chaos mace", chance = 6.12 },
		{ "plagueroot offshoot", chance = 6.12 },
		{ "magic sulphur", chance = 6.12 },
		{ "living vine bow", chance = 4.08 },
		{ "giant emerald", chance = 4.08 },
		{ "soul stone", chance = 4.08 },
		{ "living armor", chance = 4.08 },
		{ "turquoise tendril lantern", chance = 2.04 },
		{ "ring of the sky", chance = 2.04 },
		{ "abyss hammer", chance = 2.04 },
		{ 3341, chance = 3.13 }, -- arcane staff
	},

	resists = { energy = 1, earth = 100, fire = -10 },
	absorbs = { earth = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 210, attack = 560 },
		-- poison
		{ over_time = { condition = "poison", total = { 200, 1000 }, every = 1 }, every = 1, chance = 7, range = 2, effect = "blocked hit", missile = "poison" },
		{ element = "physical", damage = { 350, 1050 }, every = 1, chance = 7, radius = 6, effect = "explosion hit" },
		{ element = "earth", damage = { 20, 100 }, every = 1, chance = 50, radius = 5, effect = "blocked hit" },
		{ leaves = "poison field", every = 1, chance = 4, radius = 8, effect = "explosion hit" },
		{ element = "earth", damage = { 350, 650 }, every = 1, chance = 34, range = 7, radius = 7, effect = "small plants", missile = "poison", aim = "target" },
		{ element = "earth", damage = { 250, 600 }, every = 1, chance = 13, length = 8, effect = "explosion hit" },
		{ element = "earth", damage = { 350, 600 }, every = 1, chance = 10, length = 8, effect = "small plants" },
	},

	armor = 60, defense = 60,
	defenses = {
		{ heals = { 500, 1000 }, every = 1, chance = 15, effect = "blue magic" },
		{ heals = { 200, 300 }, every = 1, chance = 25, effect = "blue magic" },
		{ hastens = { by = 1.8, lasts = 3 }, every = 1, chance = 10, effect = "red magic" },
	},
})
