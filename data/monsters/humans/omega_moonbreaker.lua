-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Omega Moonbreaker", {
	health = 33800, experience = 48500, speed = 182,
	outfit = { look = 1988, head = 10, body = 10, legs = 10, feet = 10, addons = 3 },
	corpse = 55766,

	bestiary = {
		number = 2886, class = "human", kills = { 200, 2000, 5000 }, points = 100, stars = 5,
		places = "Unknown.",
	},

	resists = { physical = 8, energy = -4, earth = 4, fire = 8, ice = -6, holy = -6, death = -12 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1080 } },
		{ element = "fire", damage = { 810, 1440 }, chance = 16, range = 7, radius = 3, effect = "fire area", missile = "fire", aim = "target" },
		{ element = "physical", damage = { 810, 1440 }, chance = 14, length = 4, spread = 3, effect = "explosion hit" },
		{ element = "fire", damage = { 720, 1350 }, chance = 12, radius = 3, effect = "fire area" },
	},

	armor = 120, defense = 120, mitigation = 4.68,
})
