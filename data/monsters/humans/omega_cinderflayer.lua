-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Omega Cinderflayer", {
	health = 31400, experience = 45500, speed = 178,
	outfit = { look = 1989, head = 77, body = 77, legs = 77, feet = 77, addons = 3 },
	corpse = 55770,

	bestiary = {
		number = 2887, class = "human", kills = { 200, 2000, 5000 }, points = 100, stars = 5,
		places = "Unknown.",
	},

	resists = { physical = 6, energy = -9, earth = 4, fire = 8, ice = -5, holy = -8, death = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1080 } },
		{ element = "physical", damage = { 810, 1440 }, chance = 16, range = 7, radius = 3, effect = "hit area", missile = "large rock", aim = "target" },
		{ element = "fire", damage = { 810, 1440 }, chance = 14, length = 4, spread = 3, effect = "fire area" },
		{ element = "physical", damage = { 720, 1350 }, chance = 12, radius = 3, effect = "hit area" },
	},

	armor = 115, defense = 115, mitigation = 4.49,
})
