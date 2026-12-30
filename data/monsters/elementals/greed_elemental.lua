-- ASSUMED(15.40): speed, armor, mitigation and how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Greed Elemental", {
	health = 4250, experience = 3750, speed = 170,
	outfit = { look = 1998 },
	race = "ink",
	corpse = 55887,

	bestiary = {
		number = 2899, class = "elemental", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Greed Dimension.",
	},

	loot = {
		{ 3035, count = { 4, 9 } }, -- platinum coin
		{ "small ruby", chance = 11.33 },
		{ "miasmic pustule", chance = 9.33 },
		{ "eye of greed", chance = 5.6 },
		{ 3039, chance = 3.73 }, -- red gem
		{ "golden sickle", chance = 2.73 },
		{ "ice rapier", chance = 1.08 },
		{ "skull staff", chance = 0.79 },
	},

	resists = { physical = -5, energy = -15, earth = 25, fire = 25, ice = -10, holy = 35, death = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 350 } },
		{ element = "ice", damage = { 200, 430 }, chance = 16, range = 7, radius = 3, effect = "ice area", missile = "ice", aim = "target" },
		{ element = "energy", damage = { 200, 420 }, chance = 14, radius = 3, effect = "purple energy" },
	},

	armor = 45, defense = 45, mitigation = 1.65,
})
