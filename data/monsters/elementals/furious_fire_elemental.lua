-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Furious Fire Elemental", {
	health = 280, experience = 220, speed = 95,
	outfit = { look = 49 },
	race = "fire",
	corpse = 8136,
	prey = false,

	bestiary = {
		number = 1000, class = "elemental", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Hellgate.",
	},

	resists = { fire = 100, ice = -25, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 100 } },
		{ leaves = "fire field", chance = 20, range = 7, radius = 1, missile = "fire", aim = "target" },
		{ element = "fire", damage = { 0, 120 }, chance = 20, range = 7, radius = 2, effect = "explosion hit", missile = "fire", aim = "target" },
	},

	armor = 18, defense = 18, mitigation = 0.8,
})
