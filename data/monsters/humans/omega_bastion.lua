-- ASSUMED(15.40): armor, mitigation and how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Omega Bastion", {
	health = 10600, experience = 8400, speed = 170,
	outfit = { look = 1989, addons = 2 },
	corpse = 55420,

	bestiary = {
		number = 2884, class = "human", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Unknown.",
	},

	loot = {
		{ 3035, chance = 64.29, count = 28 }, -- platinum coin
		{ "small ruby", chance = 15.76, count = 3 },
		{ "red crystal fragment", chance = 10.03 },
		{ "magma clump", chance = 9.61 },
		{ "blazing bone", chance = 7.17 },
		{ 3039, chance = 4.62 }, -- red gem
		{ "broken gullet lenses", chance = 3.51 },
		{ "flaming arrow", chance = 1.72, count = 5 },
		{ 3450, chance = 1.49, count = 5 }, -- power bolt
		{ "coal", chance = 1.41 },
		{ "onyx arrow", chance = 1.34, count = 5 },
		{ "magma amulet", chance = 1.14 },
		{ "magma coat", chance = 0.88 },
		{ "magma legs", chance = 0.5 },
	},

	resists = { physical = 5, energy = -9, earth = 4, fire = 8, ice = -5, holy = -8, death = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 600 } },
		{ element = "physical", damage = { 450, 800 }, chance = 16, range = 7, radius = 3, effect = "hit area", missile = "large rock", aim = "target" },
		{ element = "fire", damage = { 450, 800 }, chance = 14, length = 4, spread = 3, effect = "fire area" },
		{ element = "physical", damage = { 400, 750 }, chance = 12, radius = 3, effect = "hit area" },
	},

	armor = 100, defense = 100, mitigation = 3.45,
})
