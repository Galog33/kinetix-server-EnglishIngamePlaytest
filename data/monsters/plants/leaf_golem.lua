monster("Leaf Golem", {
	health = 90, experience = 45, speed = 68,
	outfit = { look = 567 },
	race = "undead",
	corpse = 19041,
	illusionable = true, pushes_creatures = false,

	bestiary = {
		number = 979, class = "plant", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Leaf dungeon in Hellgate, Lair of the Treeling Witch, Forest Fury Camp and in the Forest Fury version of the Forsaken Mine.",
	},

	avoids = { "fire", "energy", "poison" },

	says = { "*crackle*", "*swwwwishhhh*" },

	loot = {
		{ "gold coin", chance = 87.46, count = 27 },
		{ "fir cone", chance = 14.93 },
		{ "dowser", chance = 12.19 },
		{ "swampling club", chance = 5.13 },
		{ "white mushroom", chance = 4.92, count = 3 },
		{ "small emerald", chance = 0.95 },
	},

	resists = { earth = 40, fire = -5, ice = -5 },

	attacks = {
		{ "melee", damage = { 0, 90 } },
		{ element = "physical", damage = { 0, 15 }, chance = 15, range = 7, missile = "small stone" },
		{ slows = { by = 0.6, lasts = 9 }, chance = 20, radius = 3, effect = "small plants" },
	},

	armor = 11, defense = 10, mitigation = 0.64,
})
