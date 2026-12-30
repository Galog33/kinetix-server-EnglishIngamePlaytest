monster("War Golem", {
	health = 4300, experience = 2680, speed = 160,
	outfit = { look = 326 },
	race = "venom",
	corpse = 9092,
	light = { level = 3, color = 180 },

	bestiary = {
		number = 533, class = "construct", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Factory Quarter.",
	},

	says = {
		"Azerus barada nikto!",
		"Klonk klonk klonk",
		"Engaging Enemy!",
		"Threat level processed.",
		"Charging weapon systems!",
		"Auto repair in progress.",
		"The battle is joined!",
		"Termination initialized!",
		"Rrrtttarrrttarrrtta",
		"Eliminated",
	},

	loot = {
		{ 3031, chance = 99.6, count = 264 }, -- gold coin
		{ 7643, chance = 10.08 }, -- ultimate health potion
		{ 3410, chance = 9 }, -- plate shield
		{ 238, chance = 8.86 }, -- great mana potion
		{ "war crystal", chance = 8.2 },
		{ 3282, chance = 7 }, -- morning star
		{ 3413, chance = 6.5 }, -- battle shield
		{ 3326, chance = 6.4 }, -- epee
		{ 3265, chance = 5.5 }, -- two handed sword
		{ 953, chance = 5.26, count = 5 }, -- nail
		{ 8895, chance = 3.49 }, -- rusted armor
		{ 5880, chance = 1.92 }, -- iron ore
		{ 3097, chance = 1.21 }, -- dwarven ring
		{ 9065, chance = 1.08 }, -- crystal pedestal
		{ 3061, chance = 1 }, -- life crystal
		{ 7439, chance = 0.9 }, -- berserk potion
		{ 3093, chance = 0.81 }, -- club ring
		{ 7428, chance = 0.77 }, -- bonebreaker
		{ 3554, chance = 0.62 }, -- steel boots
		{ 9067, chance = 0.13 }, -- crystal of power
		{ 7422, chance = 0.12 }, -- jade hammer
		{ 820, chance = 0.09 }, -- lightning boots
		{ 7403, chance = 0.05 }, -- berserker
		{ 12305, chance = 0.0101 }, -- tin key
	},

	resists = { physical = 10, energy = 5, earth = 50, fire = 15, ice = 30, holy = 50, death = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 550 } },
		{ element = "energy", damage = { 165, 220 }, chance = 15, range = 7, missile = "energy" },
		{ becomes = { monster = "skeleton", lasts = 3 }, chance = 1, range = 7 },
		{ "war golem electrify", chance = 15, range = 1 },
		{ "war golem skill reducer", chance = 10 },
	},

	armor = 35, defense = 40, mitigation = 1.87,
	defenses = {
		{ hastens = { by = 0.3, lasts = 5 }, chance = 15, effect = "red magic" },
		{ heals = { 200, 250 }, chance = 15, effect = "blue magic" },
	},
})
