monster("Slug", {
	health = 255, experience = 70, speed = 52,
	outfit = { look = 407 },
	race = "venom",
	corpse = 12526,
	illusionable = true, pushes_creatures = false, prey = false,

	bestiary = {
		number = 731, class = "vermin", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "South-east of Venore, Swamp Troll Cave.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },

	says = { "Sluuurz", "Sluuuurp" },

	loot = {
		{ "gold coin", chance = 62, count = 40 },
		{ "worm", chance = 5, count = 3 },
	},

	resists = { physical = -10, earth = 50, fire = -15, ice = -5 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 44 } },
		{ element = "earth", damage = { 5, 40 }, every = 1, chance = 15, range = 7, missile = "poison" },
	},

	armor = 8, defense = 15, mitigation = 0.64,
})
