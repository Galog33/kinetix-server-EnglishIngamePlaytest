monster("Juvenile Bashmu", {
	health = 7500, experience = 4500, speed = 195,
	outfit = { look = 1408, body = 112, legs = 3, feet = 79 },
	corpse = 36967,
	light = { level = 1, color = 0 },

	bestiary = {
		number = 2101, class = "magical", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Salt Caves",
	},

	retarget = { every = 2, chance = 20 },
	prefers = {},

	says = { "*rattle*", "Hiss!", "Hsssssss!" },

	loot = {
		{ "platinum coin", chance = 70, count = 19 },
		{ "great spirit potion", chance = 14.7, count = 2 },
		{ "ultimate health potion", chance = 10.7, count = 4 },
		{ "blue crystal shard", chance = 6.16 },
		{ "bashmu tongue", chance = 5.84 },
		{ "bashmu feather", chance = 4.62 },
		{ "green crystal shard", chance = 3.666 },
		{ "cyan crystal fragment", chance = 3.34 },
		{ 3039, chance = 2.39 }, -- red gem
		{ "violet gem", chance = 2.34 },
		{ "lightning legs", chance = 2.23 },
		{ "diamond sceptre", chance = 2.18 },
		{ "lightning pendant", chance = 2.18 },
		{ "bashmu fang", chance = 2.12 },
		{ "yellow gem", chance = 2.07 },
		{ "war hammer", chance = 1.54 },
		{ "violet crystal shard", chance = 1.49 },
		{ "dragonbone staff", chance = 1.43 },
		{ "amber staff", chance = 1.27 },
		{ "lightning boots", chance = 1.27 },
		{ "green gem", chance = 1.22 },
		{ "spellweaver's robe", chance = 1.11 },
		{ "pair of iron fists", chance = 1.01 },
		{ "skull staff", chance = 0.96 },
		{ "crystal mace", chance = 0.8 },
		{ "chaos mace", chance = 0.53 },
	},

	resists = { energy = 5, earth = 5, ice = -10, holy = -20, death = 5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 400 } },
		{ element = "energy", damage = { 300, 400 }, chance = 50, length = 4, effect = "energy area" },
		{ element = "energy", damage = { 400, 500 }, chance = 40, range = 3, radius = 3, effect = "energy hit" },
		{ element = "earth", damage = { 400, 500 }, chance = 20, range = 7, missile = "earth arrow" },
	},

	armor = 75, defense = 75, mitigation = 3.5,
	defenses = {
		{ heals = { 100, 150 }, chance = 20, effect = "blue magic" },
	},
})
