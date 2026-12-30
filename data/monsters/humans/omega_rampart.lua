-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Omega Rampart", {
	health = 34500, experience = 50500, speed = 202,
	outfit = { look = 1990, head = 86, body = 91, legs = 91, feet = 91, addons = 3 },
	corpse = 55759,

	bestiary = {
		number = 2888, class = "human", kills = { 200, 2000, 5000 }, points = 100, stars = 5,
		places = "Unknown.",
	},

	resists = { physical = 6, energy = -8, earth = 8, fire = 18, ice = -7, holy = -14, death = -4 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1080 } },
		{ element = "death", damage = { 810, 1440 }, chance = 16, range = 7, radius = 3, effect = "death area", missile = "sudden death", aim = "target" },
		{ element = "physical", damage = { 810, 1440 }, chance = 14, length = 4, spread = 3, effect = "explosion hit" },
		{ element = "death", damage = { 720, 1350 }, chance = 12, radius = 3, effect = "death area" },
	},

	armor = 107, defense = 107, mitigation = 4.78,
})
