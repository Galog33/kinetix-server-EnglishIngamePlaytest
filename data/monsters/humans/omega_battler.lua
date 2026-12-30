-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Omega Battler", {
	health = 11200, experience = 9000, speed = 195,
	outfit = { look = 1990, addons = 2 },
	corpse = 55424,

	bestiary = {
		number = 2885, class = "human", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Unknown.",
	},

	loot = {
		{ 3035, chance = 80.71, count = 27 }, -- platinum coin
		{ "small ruby", chance = 14.46, count = 3 },
		{ "magma clump", chance = 12.9 },
		{ "red crystal fragment", chance = 8.74 },
		{ "blazing bone", chance = 5.37 },
		{ "gullet moonstone splinter", chance = 4.21 },
		{ "wand of inferno", chance = 2.79 },
		{ "wand of everblazing", chance = 1.6 },
		{ "coal", chance = 1.42 },
		{ "burnt scroll", chance = 1.11 },
		{ "magma coat", chance = 0.89 },
	},

	resists = { physical = 3, energy = -8, earth = 10, fire = 18, ice = -7, holy = -14, death = -4 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 600 } },
		{ element = "death", damage = { 450, 800 }, chance = 16, range = 7, radius = 3, effect = "death area", missile = "sudden death", aim = "target" },
		{ element = "physical", damage = { 450, 800 }, chance = 14, length = 4, spread = 3, effect = "explosion hit" },
		{ element = "death", damage = { 400, 750 }, chance = 12, radius = 3, effect = "death area" },
	},

	armor = 110, defense = 110, mitigation = 3.45,
})
