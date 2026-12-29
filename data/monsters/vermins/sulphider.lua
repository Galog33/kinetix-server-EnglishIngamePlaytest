local beast = {
	health = 21000, experience = 13328, speed = 215,
	outfit = { look = 1546, head = 85, body = 1, legs = 85, feet = 105, addons = 3 },
	corpse = 39275,

	bestiary = {
		number = 2264, class = "vermin", kills = { 200, 2000, 5000 }, points = 100, stars = 5,
		places = "Monster Graveyard",
	},

	prefers = { nearest = 100 },

	says = { "Tikkee...Takka..." },

	loot = {
		{ "Sulphur Powder", chance = 29.6 },
		{ "Sulphider Shell", chance = 24.66 },
		{ "Ultimate Mana Potion", chance = 14.62 },
		{ "Crystal Coin", chance = 14.43, count = 3 },
		{ "White Pearl", chance = 5.01 },
		{ "Fire Axe", chance = 2.45 },
		{ "Magma Boots", chance = 1.6 },
		{ "Crown Shield", chance = 1.23 },
		{ "Amber Staff", chance = 1.15 },
		{ "Amulet of Loss", chance = 0.85 },
	},

	resists = { fire = 20, ice = -20, holy = -10, death = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1000 } },
		{ element = "fire", damage = { 650, 1060 }, every = 3.5, chance = 40, range = 7, radius = 4, effect = "fire area", missile = "fire", aim = "target" },
		{ "blast ring", damage = { 600, 1100 }, every = 4, chance = 35 },
	},

	armor = 83, defense = 110, mitigation = 2.11,
}

monster("Sulphider", beast)
monster("Sulphider (Primal)", include("primal").beast(beast))
