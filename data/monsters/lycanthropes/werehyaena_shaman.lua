monster("Werehyaena Shaman", {
	health = 2500, experience = 2200, speed = 110,
	outfit = { look = 1300, legs = 94, feet = 95 },
	corpse = 34189,

	bestiary = {
		number = 1964, class = "lycanthrope", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "This monster you can find in Hyaena Lairs.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	avoids = { "energy" },

	says = { "Curse ... you!", "Grrr!", "Snarl!" },

	loot = {
		{ "platinum coin" },
		{ "great mana potion", chance = 20.07 },
		{ "werehyaena nose", chance = 15.55 },
		{ "small amethyst", chance = 10.84, count = 2 },
		{ "green crystal splinter", chance = 9.12 },
		{ "hailstorm rod", chance = 6.43 },
		{ "doublet", chance = 5.39 },
		{ "brown crystal splinter", chance = 5.03 },
		{ "wand of starstorm", chance = 4.92 },
		{ "small enchanted emerald", chance = 4.63, count = 5 },
		{ 3091, chance = 4.49 }, -- sword ring
		{ "wand of voodoo", chance = 3.99 },
		{ "protection amulet", chance = 2.66 },
		{ "black shield", chance = 2.63 },
		{ "moonlight crystals", chance = 1.25 },
		{ "werehyaena talisman", chance = 0.65 },
		{ "werehyaena trophy", chance = 0.14 },
	},

	resists = { earth = 40, fire = 25, ice = -20, holy = 5, death = -5 },
	immune = { "paralysis", "outfit", "invisibility", "bleeding" },

	attacks = {
		{ "melee", damage = { 0, 260 } },
		{ element = "death", damage = { 280, 325 }, chance = 10, radius = 3, effect = "poison hit" },
		{ element = "earth", damage = { 280, 315 }, chance = 17, range = 5, radius = 4, effect = "green rings", missile = "earth", aim = "target" },
		{ element = "death", damage = { 370, 430 }, chance = 15, range = 5, radius = 1, effect = "death area", missile = "death", aim = "target" },
		{ element = "death", damage = { 280, 325 }, chance = 13, length = 3, effect = "death area" },
	},

	armor = 38,
	mitigation = 1.44,
	defenses = {
		{ hastens = { by = 0.2, lasts = 5 }, chance = 15, effect = "blue magic" },
	},
})
