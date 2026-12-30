monster("Forest Fury", {
	health = 480, experience = 330, speed = 110,
	outfit = { look = 569 },
	corpse = 19042,
	illusionable = true,

	bestiary = {
		number = 980, class = "magical", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Forest Fury Camp and in the Forest Fury version of the Forsaken Mine.",
	},

	distance = 4, steady = 80,
	avoids = { "fire", "energy", "poison" },

	says = { "To arms, sisters!", "Feel the wrath of mother forest!", "By the power of Greenskull!" },

	loot = {
		{ "gold coin", chance = 87.25, count = 53 },
		{ "crossbow", chance = 2.75 },
		{ "bolt", chance = 48.27, count = 15 },
		{ "meat", chance = 24.93 },
		{ "piercing bolt", chance = 14.9, count = 5 },
		{ "elvish bow", chance = 0.09 },
		{ "small topaz", chance = 0.47 },
		{ "elven hoof", chance = 7.03 },
		{ "venison", chance = 13.21 },
	},

	resists = { fire = -5, holy = 10, death = 40 },

	attacks = {
		{ "melee", damage = { 0, 125 } },
		{ element = "physical", damage = { 0, 100 }, every = 1.5, chance = 40, range = 7, radius = 4, effect = "green magic", missile = "hunting spear", aim = "target" },
		{ "forest fury skill reducer", chance = 20, range = 5 },
	},

	armor = 19, defense = 20, mitigation = 1.26,
})
