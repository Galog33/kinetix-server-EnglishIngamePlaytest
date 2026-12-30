monster("Truffle Cook", {
	health = 54, experience = 13, speed = 160,
	outfit = { look = 1751 },
	race = "undead",
	corpse = 48353,
	illusionable = true, pushable = true, hostile = false, pushes_items = false, pushes_creatures = false, prey = false,

	bestiary = {
		number = 2563, class = "fey", kills = { 5, 10, 25 }, points = 1, stars = 0,
		places = "Candia",
	},

	retarget = { every = 4, chance = 20 },
	prefers = { nearest = 100 },
	flees_below = 54,

	says = { "You have to taste my latest creation!", "Please stand still and try my newest creation.", "Delicious!" },

	resists = { earth = 25, fire = 5, ice = -5, holy = -5, death = 5 },

	attacks = {
		{ "melee", damage = { 0, 1 } },
	},

	armor = 13, defense = 5, mitigation = 0.48,
})
