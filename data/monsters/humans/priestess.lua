monster("Priestess", {
	health = 390, experience = 420, speed = 85,
	outfit = { look = 58 },
	corpse = 18210,
	illusionable = true,

	bestiary = {
		number = 58, class = "human", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Hero Cave, Drefia ruins, Lich Hell, Tombs, Magician Quarter in Yalahar, Vengoth Castle.",
	},

	prefers = { nearest = 100 },
	distance = 4,
	avoids = { "fire", "energy", "poison" },

	says = { "Your energy is mine.", "Now your life is come to the end, hahahaha!", "Throw the soul on the altar!" },

	loot = {
		{ 2828, chance = 0.89 }, -- book
		{ 2948, chance = 1.41 }, -- wooden flute
		{ "piggy bank", chance = 0.09 },
		{ "crystal necklace", chance = 0.64 },
		{ "talon", chance = 0.75 },
		{ "hailstorm rod", chance = 1.1 },
		{ 3076, chance = 1.25 }, -- crystal ball
		{ 2948, chance = 1.4 }, -- wooden flute
		{ "clerical mace", chance = 1.5 },
		{ "black shield", chance = 0.21 },
		{ "red apple", chance = 7.5, count = 2 },
		{ "goat grass", chance = 11.72 },
		{ "wood mushroom", chance = 3.24 },
		{ "sling herb", chance = 13.2 },
		{ "powder herb", chance = 5.9 },
		{ "mana potion", chance = 0.85 },
		{ "cultish robe", chance = 1.8 },
		{ "black hood", chance = 5.23 },
		{ "dark rosary", chance = 9.84 },
	},

	resists = { physical = -10, earth = 70, fire = 40, holy = -10, death = 10 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 75 } },
		{ element = "death", damage = { 55, 120 }, chance = 20, range = 7, effect = "death area", missile = "sudden death" },
		{ element = "mana drain", damage = { 2, 170 }, chance = 15, range = 7 },
		-- poison
		{ chance = 15, range = 7, missile = "poison" }, -- it only shows; the file of Canary has a condition without damage
	},

	armor = 30, defense = 15, mitigation = 1.32,
	defenses = {
		{ heals = { 50, 80 }, chance = 15, effect = "blue magic" },
	},

	summons = {
		most = 2,
		{ "ghoul", chance = 10 },
	},
})
