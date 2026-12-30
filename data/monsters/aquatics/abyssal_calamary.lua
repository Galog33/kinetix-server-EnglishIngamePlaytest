monster("Abyssal Calamary", {
	health = 300, experience = 200, speed = 140,
	outfit = { look = 451 },
	corpse = 13853,
	illusionable = true, pushes_items = false, pushes_creatures = false, prey = false,

	bestiary = {
		number = 1105, class = "aquatic", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Seacrest Grounds.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 89,
	avoids = { "energy" },

	loot = {
		{ 3581, chance = 9.68 }, -- shrimp
		{ 3578, chance = 10.77 }, -- fish
		{ "black pearl", chance = 1.5 },
		{ "white pearl", chance = 0.83 },
		{ "small sapphire", chance = 0.25, count = 3 },
		{ "small ruby", chance = 0.5, count = 3 },
		{ "small amethyst", chance = 0.75, count = 3 },
	},

	resists = { physical = -5, energy = -5, earth = 100, fire = 100, drown = 100 },
	immune = { "paralysis", "invisibility" },

	armor = 13, defense = 13, mitigation = 0.56,
})
