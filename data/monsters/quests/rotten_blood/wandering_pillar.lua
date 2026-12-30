monster("Wandering Pillar", {
	health = 37000, experience = 23200, speed = 190,
	outfit = { look = 1657 },
	race = "undead",
	corpse = 43828,


	bestiary = {
		number = 2395, class = "construct", kills = { 200, 2000, 5000 }, points = 100, stars = 5,
		places = "Darklight Core",
	},

	flees_below = 50,
	avoids = { "fire" },

	says = { "POWERRR!!", "DARKNESS. DEATH. ENERGIES.", "TREMMMBLE!" },

	loot = {
		{ "crystal coin", chance = 56.4 },
		{ "darklight obsidian axe", chance = 11.604 },
		{ "fire sword", chance = 6.589 },
		{ "basalt crumbs", chance = 6.482 },
		{ "dark helmet", chance = 5.932 },
		{ "magma clump", chance = 4.958 },
		{ "darklight core", chance = 4.718 },
		{ 3039, chance = 4.66 }, -- red gem
		{ "sulphurous stone", chance = 4.651 },
		{ 12600, chance = 4.23, count = 4 }, -- coal
		{ "magma boots", chance = 4.023 },
		{ "onyx chip", chance = 3.62, count = 2 },
		{ "green gem", chance = 2.76 },
		{ "magma coat", chance = 1.81 },
		{ "basalt core", chance = 0.7 },
	},

	resists = { physical = -15, energy = -10, fire = 60, holy = 50, death = -15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1200 } },
		{ element = "energy", damage = { 1400, 1650 }, chance = 20, length = 8, spread = 3, effect = "blue spark" },
		{ element = "energy", damage = { 1100, 1500 }, chance = 20, radius = 5, effect = "pink beam" },
		{ element = "fire", damage = { 1400, 1700 }, chance = 20, radius = 5, effect = "burning", aim = "target" },
		{ "largeholyring", damage = { 900, 1250 }, every = 3, chance = 15 },
	},

	armor = 120, defense = 120, mitigation = 4.15,
})
