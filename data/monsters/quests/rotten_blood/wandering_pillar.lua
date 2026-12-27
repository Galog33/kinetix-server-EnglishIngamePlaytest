monster("Wandering Pillar", {
	health = 37000, experience = 23200, speed = 190,
	outfit = { look = 1657 },
	race = "undead",
	corpse = 43828,
	illusionable = true,

	bestiary = {
		number = 2395, class = "construct", kills = { 200, 2000, 5000 }, points = 100, stars = 5,
		places = "Darklight Core",
	},

	flees_below = 50,
	avoids = { "fire" },

	says = { "POWERRR!!", "DARKNESS. DEATH. ENERGIES.", "TREMMMBLE!" },

	loot = {
		{ "crystal coin", chance = 5.25 },
		{ "darklight obsidian axe", chance = 11.604 },
		{ "basalt crumbs", chance = 6.482 },
		{ "sulphurous stone", chance = 4.651 },
		{ "magma boots", chance = 4.023 },
		{ 12600, chance = 7.763, count = 4 }, -- coal
		{ "dark helmet", chance = 5.932 },
		{ "magma coat", chance = 9.308 },
		{ "onyx chip", chance = 7.374, count = 2 },
		{ "darklight core", chance = 4.718 },
		{ "fire sword", chance = 6.589 },
		{ "magma clump", chance = 4.958 },
		{ 3039, chance = 7.853 }, -- red gem
		{ "green gem", chance = 10.188 },
		{ "basalt core", chance = 7.157 },
	},

	resists = { physical = -10, energy = 60, earth = -15, fire = -15, ice = 45, death = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1200 } },
		{ element = "energy", damage = { 1400, 1650 }, chance = 20, length = 8, spread = 3, effect = "blue spark" },
		{ element = "energy", damage = { 1100, 1500 }, chance = 20, radius = 5, effect = "pink beam" },
		{ element = "fire", damage = { 1400, 1700 }, chance = 20, radius = 5, effect = "burning", aim = "target" },
		{ "largeholyring", damage = { 900, 1250 }, every = 3, chance = 15 },
	},

	armor = 120, defense = 120, mitigation = 2.75,
})
