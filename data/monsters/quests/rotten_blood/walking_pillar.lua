monster("Walking Pillar", {
	health = 38000, experience = 22600, speed = 190,
	outfit = { look = 1656 },
	race = "undead",
	corpse = 43824,


	bestiary = {
		number = 2394, class = "construct", kills = { 200, 2000, 5000 }, points = 100, stars = 5,
		places = "Darklight Core",
	},

	flees_below = 50,
	avoids = { "fire" },

	says = { "TREEMBLE" },

	loot = {
		{ "crystal coin", chance = 49.1 },
		{ "yellow darklight matter", chance = 16 },
		{ "magma clump", chance = 10.296 },
		{ "darklight basalt chunk", chance = 8.83 },
		{ 12600, chance = 7.64, count = 4 }, -- coal
		{ "darklight core", chance = 6.74 },
		{ "onyx chip", chance = 4.69, count = 2 },
		{ "ultimate mana potion", chance = 4.15, count = 3 },
		{ "fire sword", chance = 3.58 },
		{ "strange helmet", chance = 3.18 },
		{ "blue gem", chance = 0.827 },
		{ "magma legs", chance = 0.611 },
		{ "white gem", chance = 0.324 },
	},

	resists = { physical = -10, energy = 60, earth = -15, fire = -15, ice = 45, death = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1500 } },
		{ element = "energy", damage = { 1400, 1650 }, chance = 10, length = 8, spread = 3, effect = "blue spark" },
		{ element = "holy", damage = { 1500, 1800 }, chance = 20, radius = 5, effect = "purple smoke", aim = "target" },
		{ element = "holy", damage = 1200, chance = 10, radius = 5, effect = "ghostly bite", aim = "target" },
		{ "extended energy chain", damage = { 800, 1200 }, chance = 5 },
		{ "largepinkring", damage = { 1100, 1600 }, every = 3.5, chance = 10 },
		{ "darkfield", chance = 10, range = 7 },
	},

	armor = 120, defense = 120, mitigation = 4.39,
})
