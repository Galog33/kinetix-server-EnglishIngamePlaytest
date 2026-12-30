-- ASSUMED(15.40): armor, mitigation and how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Omega Bulwark", {
	health = 11400, experience = 8600, speed = 170,
	outfit = { look = 1988, addons = 2 },
	corpse = 55416,

	bestiary = {
		number = 2883, class = "human", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Unknown.",
	},

	loot = {
		{ 3035, count = 17 }, -- platinum coin
		{ "small ruby", chance = 13.23, count = 3 },
		{ "magma clump", chance = 13.01 },
		{ "red crystal fragment", chance = 10.18 },
		{ "piece of red gullet metal", chance = 6.55 },
		{ "blazing bone", chance = 5.43 },
		{ "slightly rusted armor", chance = 3.1 },
		{ "fire sword", chance = 2.74 },
		{ "fire axe", chance = 2.47 },
		{ "black shield", chance = 1.44 },
		{ "coal", chance = 1.12 },
	},

	resists = { physical = 5, energy = -4, earth = 4, fire = 8, ice = -6, holy = -6, death = -12 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 600 } },
		{ element = "fire", damage = { 450, 800 }, chance = 16, range = 7, radius = 3, effect = "fire area", missile = "fire", aim = "target" },
		{ element = "physical", damage = { 450, 800 }, chance = 14, length = 4, spread = 3, effect = "explosion hit" },
		{ element = "fire", damage = { 400, 750 }, chance = 12, radius = 3, effect = "fire area" },
	},

	armor = 105, defense = 105, mitigation = 3.45,
})
