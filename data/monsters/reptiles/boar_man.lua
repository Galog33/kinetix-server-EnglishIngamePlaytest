monster("Boar Man", {
	health = 9200, experience = 7720, speed = 160,
	outfit = { look = 1603 },
	corpse = 42218,
	illusionable = true,

	bestiary = {
		number = 2339, class = "humanoid", kills = { 100, 1000, 2500 }, points = 50, stars = 4, occurrence = "uncommon",
		places = "Ingol",
	},

	prefers = { nearest = 100 },

	says = { "Oink!", "Hungerrr!", "Grunt!" },

	loot = {
		{ "platinum coin", chance = 78.95, count = 22 },
		{ "red crystal fragment", chance = 9.83, count = 6 },
		{ 3039, chance = 6.39, count = 2 }, -- red gem
		{ "boar man hoof", chance = 4.64, count = 2 },
		{ "great health potion", chance = 3.81, count = 4 },
		{ "sapphire hammer", chance = 2.7 },
		{ "crystal mace", chance = 2.16 },
		{ "crystal sword", chance = 1.31 },
		{ "tower shield", chance = 0.93 },
		{ 3007, chance = 0.71 }, -- crystal ring
	},

	resists = { physical = 15, energy = 15, earth = 5, fire = 15, ice = 5, holy = -10, death = 5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 498 } },
		{ element = "physical", damage = { 375, 392 }, every = 2.3, chance = 30, range = 7, missile = "throwing knife" },
		{ element = "death", damage = { 386, 480 }, every = 2.6, chance = 40, range = 7, missile = "sudden death" },
		{ element = "physical", damage = { 60, 140 }, every = 2.9, chance = 30, range = 1, radius = 4, effect = "explosion" },
		{ element = "energy", damage = { 311, 400 }, every = 3.2, chance = 35, length = 8, spread = 3, effect = "energy hit" },
	},

	armor = 72, defense = 50,
})
