monster("Flimsy Lost Soul", {
	health = 4000, experience = 4500, speed = 240,
	outfit = { look = 1268, body = 6, feet = 116 },
	race = "undead",
	corpse = 32610,
	illusionable = true,

	bestiary = {
		number = 1864, class = "undead", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Brain Grounds, Netherworld, Zarganash.",
	},

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },

	says = { "Woo woo!", "cheeuu, cheeuuu!", "Help! Help!" },

	loot = {
		{ "platinum coin", count = 2 },
		{ "lost soul", chance = 30.3 },
		{ "wand of cosmic energy", chance = 7.26 },
		{ "springsprout rod", chance = 5.12 },
		{ "death toll", chance = 3.54 },
		{ "terra rod", chance = 3.03 },
		{ "hailstorm rod", chance = 2.83 },
		{ "ensouled essence", chance = 2.26 },
		{ "necklace of the deep", chance = 1.76 },
		{ "cursed bone", chance = 1.57 },
		{ "wand of starstorm", chance = 1.52 },
		{ "glacial rod", chance = 0.96 },
		{ "wand of voodoo", chance = 0.33 },
		{ "stone skin amulet", chance = 0.001 }, -- ASSUMED(15.40): the chance
	},

	resists = { physical = 50, energy = 20, earth = 20, holy = -20, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 100, 500 } },
		{ element = "earth", damage = { 150, 550 }, every = 1.7, chance = 15, radius = 3, effect = "poison hit", missile = "envenomed arrow", aim = "target" },
		{ element = "energy", damage = { 150, 550 }, every = 1.7, chance = 25, length = 4, effect = "energy hit" },
		{ element = "death", damage = { 150, 550 }, every = 1.7, chance = 35, radius = 3, effect = "death area" },
	},

	armor = 79, defense = 40, mitigation = 3.54,
})
