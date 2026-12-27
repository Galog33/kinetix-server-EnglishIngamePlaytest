monster("Chocolate Blob", {
	health = 70, experience = 17, speed = 80,
	outfit = { look = 1732 },
	race = "undead",
	corpse = 48108,
	illusionable = true, pushable = true, hostile = false, pushes_items = false, pushes_creatures = false, prey = false,

	bestiary = {
		number = 2550, class = "slime", kills = { 5, 10, 25 }, points = 1, stars = 0,
		places = "Candia",
	},

	retarget = { every = 4, chance = 20 },
	prefers = { nearest = 100 },
	flees_below = 70,

	says = { "*Splotch*", "Smudge" },

	resists = { physical = 30, earth = 35, fire = 40, ice = -5, holy = 10, death = 25 },

	attacks = {
		{ "melee", damage = { 0, 1 } },
	},

	armor = 11, defense = 5, mitigation = 0.36,
})
