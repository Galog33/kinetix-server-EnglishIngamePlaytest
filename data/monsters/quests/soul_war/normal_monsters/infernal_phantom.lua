monster("Infernal Phantom", {
	health = 26000, experience = 15770, speed = 200,
	outfit = { look = 1298, head = 114, body = 80, legs = 94, feet = 78 },
	race = "undead",
	corpse = 34125,
	pushes_creatures = false,

	bestiary = {
		number = 1933, class = "undead", kills = { 200, 2000, 5000 }, points = 100, stars = 5,
		places = "Claustrophobic Inferno.",
	},

	retarget = false,
	distance = 4,

	says = { "Ashes to ashes.", "Burn, baby! Burn!" },

	loot = {
		{ "crystal coin", chance = 61.9 },
		{ "terra rod", chance = 34.07 },
		{ "ultimate health potion", chance = 24.4, count = 4 },
		{ "hailstorm rod", chance = 7.46 },
		{ "springsprout rod", chance = 4.64 },
		{ "infernal heart", chance = 4.44 },
		{ "underworld rod", chance = 3.83 },
		{ "fire axe", chance = 3.63 },
		{ "wand of starstorm", chance = 3.43 },
		{ "infernal robe", chance = 2.62 },
		{ "titan axe", chance = 2.02 },
		{ "glorious axe", chance = 2.01 },
		{ "wand of voodoo", chance = 1.61 },
		{ "crystal mace", chance = 1.61 },
		{ "war axe", chance = 1.41 },
		{ "warrior's axe", chance = 1.41 },
		{ "chaos mace", chance = 1.39 },
		{ "stone skin amulet", chance = 0.421 },
		{ "bag you desire", chance = 0.013 }, -- ASSUMED(15.40): the chance
	},

	resists = { physical = -10, energy = 1, earth = -10, fire = 80, ice = -20, holy = -20, death = 100 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 800 } },
		{ element = "fire", damage = { 950, 1300 }, chance = 15, range = 7, effect = "fire area", missile = "fire" },
		{ "extended fire chain", damage = { 700, 900 }, chance = 15, range = 7 },
		{ element = "death", damage = { 900, 1350 }, every = 3, chance = 20, radius = 4, effect = "fire area" },
		{ element = "fire", damage = { 980, 1250 }, chance = 15, length = 6, spread = 3, effect = "explosion hit" },
		{ element = "death", damage = { 850, 1200 }, every = 3, chance = 24, range = 7, radius = 3, effect = "death area", missile = "sudden death", aim = "target" },
	},

	armor = 100, defense = 100, mitigation = 3.92,
})
