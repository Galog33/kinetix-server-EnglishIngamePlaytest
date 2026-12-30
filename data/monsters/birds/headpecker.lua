local beast = {
	health = 16300, experience = 12930, speed = 217,
	outfit = { look = 1557, head = 85, body = 1, legs = 85, feet = 105, addons = 3 },
	corpse = 39319,

	bestiary = {
		number = 2275, class = "bird", kills = { 200, 2000, 5000 }, points = 100, stars = 5,
		places = "Crystal Enigma",
	},

	retarget = { every = 4, chance = 70 },
	prefers = { nearest = 100 },

	says = { "PICK!!!" },

	loot = {
		{ "Crystal Coin", chance = 35.16 },
		{ "Headpecker Beak", chance = 11.36 },
		{ "Headpecker Feather", chance = 7.62, count = 5 },
		{ "Furry Club", chance = 5.56 },
		{ 3595, chance = 4.95, count = 3 }, -- Carrot
		{ "Knife", chance = 4.26 },
		{ "Spike Sword", chance = 4.04 },
		{ "War Hammer", chance = 2.29 },
		{ "Titan Axe", chance = 1.72 },
		{ "Blue Gem", chance = 1.56 },
		{ "Wand of Starstorm", chance = 0.98 },
		{ "Gold Ingot", chance = 0.91 },
	},

	resists = { physical = -10, energy = 10, earth = 10, fire = -10, ice = -10, holy = 100, death = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1000 } },
		{ element = "earth", damage = { 700, 1100 }, every = 2.5, chance = 37, range = 1, effect = "black smoke" },
		{ element = "physical", damage = { 700, 1050 }, every = 4.2, chance = 35, length = 4, spread = 3, effect = "slash" },
		{ "headpecker explosion", damage = { 700, 850 }, every = 3.5, chance = 35 },
	},

	armor = 68, defense = 100, mitigation = 3.26,
}

monster("Headpecker", beast)
monster("Headpecker (Primal)", include("primal").beast(beast))
