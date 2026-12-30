monster("Gingerbread Man", {
	health = 85, experience = 22, speed = 115,
	outfit = { look = 1738 },
	race = "undead",
	corpse = 48263,
	illusionable = true, pushable = true, hostile = false, pushes_items = false, pushes_creatures = false, prey = false,

	bestiary = {
		number = 2549, class = "construct", kills = { 5, 10, 25 }, points = 1, stars = 0,
		places = "Candia",
	},

	retarget = { every = 4, chance = 20 },
	prefers = { nearest = 100 },
	flees_below = 85,

	says = {
		"I was baked just a few days ago. So much to discover here!",
		"Have you seen my truffle baker?",
		"I should visit the Candy Carnival.",
	},

	resists = { physical = 20, earth = 40, fire = -10, holy = 10, death = 20 },

	attacks = {
		{ "melee", damage = { 0, 1 } },
	},

	armor = 13, defense = 5, mitigation = 0.64,
})
