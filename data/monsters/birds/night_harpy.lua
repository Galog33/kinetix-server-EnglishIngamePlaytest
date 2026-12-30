-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Night Harpy", {
	health = 14000, experience = 21000, speed = 190,
	outfit = { look = 1899 },
	corpse = 52680,
	prey = false,

	bestiary = {
		number = 2764, class = "bird", kills = { 100, 1000, 2500 }, points = 50, stars = 4, occurrence = "uncommon",
		places = "Isle of Ada.",
	},

	says = { "WHEEE!!! WHEEE!!!" },

	loot = {
		{ "great mana potion", chance = 10.43, count = { 8, 12 } },
		{ "strong mana potion", chance = 10.03, count = { 8, 12 } },
		{ "great spirit potion", chance = 10.02, count = { 4, 8 } },
		{ "night harpy feathers", chance = 0.53, count = { 5, 10 } },
		{ "giant sapphire", chance = 0.15 },
		{ "giant amethyst", chance = 0.12 },
		{ "giant topaz", chance = 0.12 },
		{ "giant emerald", chance = 0.12 },
		{ "giant ruby", chance = 0.09 },
		{ "crystal coin", chance = 0.09, count = { 100, 100 } },
	},

	resists = { earth = 40, fire = 30, ice = -12, holy = -9, death = -9 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 700 } },
		{ element = "physical", damage = { 550, 1000 }, chance = 16, length = 5, spread = 3, effect = "white sound" },
		{ element = "death", damage = { 500, 950 }, chance = 16, range = 7, radius = 3, effect = "death area", missile = "sudden death", aim = "target" },
		{ element = "energy", damage = { 450, 850 }, chance = 12, radius = 4, effect = "energy area" },
	},

	armor = 90, defense = 90, mitigation = 3.92,
})
