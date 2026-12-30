monster("Wilting Leaf Golem", {
	health = 380, experience = 225, speed = 74,
	outfit = { look = 573 },
	corpse = 19117,
	mana = 390, illusionable = true, pushes_creatures = false,

	bestiary = {
		number = 982, class = "plant", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Forest Fury Camp, Lair of the Treeling Witch and in the Forest Fury version of the Forsaken Mine.",
	},

	avoids = { "fire", "energy" },

	says = { "*crackle*", "*swwwwishhhh*" },

	loot = {
		{ "gold coin", chance = 97.54, count = 45 },
		{ "fir cone", chance = 14.95 },
		{ "dowser", chance = 11.88 },
		{ "small emerald", chance = 1.05 },
		{ "white mushroom", chance = 5.04, count = 3 },
		{ "swampling club", chance = 4.89 },
	},

	resists = { earth = 40, fire = -5, ice = -5 },

	attacks = {
		{ "melee", damage = { 0, 120 }, every = 1.5, over_time = { condition = "poison", total = 300, every = 4 } },
		{ element = "physical", damage = { 0, 50 }, chance = 20, range = 7, radius = 1, effect = "explosion hit", missile = "large rock", aim = "target" },
		-- poison
		{ over_time = { condition = "poison", total = { 150, 200 }, every = 2 }, chance = 15, radius = 4, effect = "green rings" },
		{ slows = { by = 0.6, lasts = 15 }, chance = 20, radius = 3, effect = "red magic" },
	},

	armor = 21,
	mitigation = 1.05,
})
