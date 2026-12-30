-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Giant Rat", {
	health = 3000, experience = 2700, speed = 125,
	outfit = { look = 1993 },
	corpse = 55890,

	bestiary = {
		number = 2896, class = "mammal", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Rattica Outskirts, Rattica Underbelly, Rattica Warrens.",
	},

	says = { "Cheese!", "<Squeak!>", "<Hissss!>" },

	loot = {
		{ 3035, count = { 2, 7 } }, -- platinum coin
		{ "rat tail", chance = 4.22 },
		{ "small ruby", chance = 2.05, count = { 2, 4 } },
		{ "rat teeth", chance = 1.58 },
		{ "knight axe", chance = 0.85 },
		{ "labyrinth voucher", chance = 0.8 },
		{ 3039, chance = 0.73 }, -- red gem
		{ 3607, chance = 0.54 }, -- cheese
		{ "knight armor", chance = 0.49 },
		{ "rat family painting", chance = 0.47 },
		{ "cookie", chance = 0.16 },
	},

	resists = { physical = -10, earth = -10, ice = 25, holy = 25, death = 25 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 300 } },
		{ element = "physical", damage = { 250, 625 }, chance = 12, radius = 2, effect = "explosion hit" },
		{ element = "death", damage = { 130, 300 }, chance = 14, length = 4, spread = 3, effect = "black smoke" },
	},

	armor = 30, defense = 30, mitigation = 1.65,
})
