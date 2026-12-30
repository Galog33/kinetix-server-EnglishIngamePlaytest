monster("Thul", {
	description = "Thul",
	health = 2950, experience = 2700, speed = 260,
	outfit = { look = 46 },
	corpse = 6065,
	light = { level = 2, color = 35 },
	reward_boss = true,

	retarget = { every = 5, chance = 8 },
	flees_below = 40,
	avoids = { "energy" },

	says = { "Gaaahhh!", "Boohaa!" },

	loot = {
		{ 5895 }, -- fish fin
		{ 3035, chance = 88, count = 10 }, -- platinum coin
		{ 901, chance = 67 }, -- marlin
		{ 238, chance = 46 }, -- great mana potion
		{ 3033, chance = 38, count = 4 }, -- small amethyst
		{ 7383, chance = 35 }, -- relic sword
		{ 3391, chance = 16 }, -- crusader helmet
		{ 3381, chance = 10 }, -- crown armor
		{ "skull helmet", chance = 3.2 }, -- ASSUMED(15.40): the chance
		{ "wand of cosmic energy", chance = 1 }, -- ASSUMED(15.40): the chance
	},

	resists = { energy = -15, earth = 100, ["life drain"] = 100, ice = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 285 } },
		{ element = "ice", damage = { 108, 137 }, chance = 7, radius = 4, effect = "ice area" },
		{ element = "physical", damage = { 0, 170 }, chance = 25, radius = 3, effect = "hit area" },
		{ leaves = "poison field", chance = 19, radius = 3, missile = "poison" },
		{ slows = { by = 0.36, lasts = 5 }, chance = 18, range = 7, missile = "snowball" },
	},

	armor = 25, defense = 25, mitigation = 2.33,
	defenses = {
		{ heals = { 25, 75 }, chance = 10, effect = "blue magic" },
	},

	summons = {
		most = 2,
		{ "Massive Water Elemental", chance = 10 },
	},
})
