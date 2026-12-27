monster("Walking Pillar", {
	health = 38000, experience = 22600, speed = 190,
	outfit = { look = 1656 },
	race = "undead",
	corpse = 43824,
	illusionable = true,

	bestiary = {
		number = 2394, class = "construct", kills = { 200, 2000, 5000 }, points = 100, stars = 5,
		places = "Darklight Core",
	},

	flees_below = 50,
	avoids = { "fire" },

	says = { "TREEMBLE" },

	loot = {
		{ "crystal coin", chance = 10.967 },
		{ "yellow darklight matter", chance = 4.819 },
		{ "magma clump", chance = 10.296 },
		{ "darklight core", chance = 9.248 },
		{ 12600, chance = 7.64, count = 4 }, -- coal
		{ "darklight basalt chunk", chance = 11.57 },
		{ "onyx chip", chance = 11.548, count = 2 },
		{ "strange helmet", chance = 9.901 },
		{ "fire sword", chance = 7.512 },
		{ "ultimate mana potion", chance = 8.718, count = 3 },
		{ "blue gem", chance = 5.281 },
		{ "magma legs", chance = 13.047 },
		{ "white gem", chance = 8.942 },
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

	armor = 120, defense = 120, mitigation = 2.75,
})
