monster("Sugar Cube", {
	health = 28, experience = 19, speed = 240,
	outfit = { look = 1753 },
	race = "undead",
	corpse = 48362,
	pushable = true, hostile = false, pushes_items = false, pushes_creatures = false, prey = false,

	bestiary = {
		number = 2548, class = "fey", kills = { 5, 10, 25 }, points = 1, stars = 0,
		places = "Candia",
	},

	retarget = { every = 4, chance = 20 },
	prefers = { nearest = 100 },
	flees_below = 28,

	says = { "No I don't work in the mines right now. That's my day off.", "Catch me if you can!", "No touching please." },

	resists = { energy = -10, earth = 20, fire = -10, ice = 5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1 } },
	},

	armor = 8, defense = 5, mitigation = 0.56,
})
