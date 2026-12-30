-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Cow", {
	health = 700, experience = 400, speed = 95,
	outfit = { look = 1253 },
	corpse = 32091,
	mana = 300, summonable = true, illusionable = true, pushable = true, pushes_items = false, prey = false,

	bestiary = {
		number = 1856, class = "mammal", kills = { 50, 500, 1000 }, points = 25, stars = 3, occurrence = "rare",
		places = "Orcsoberfest Island.",
	},

	flees_below = 15, avoids = { "fire", "energy", "poison" },

	loot = {
		{ "meat", chance = 17.17, count = 22 },
		{ "veal", chance = 4.94 },
		{ "meat hammer", chance = 1.15 },
		{ "milk churn", chance = 0.55 },
		{ "cow bell", chance = 0.29 },
	},

	resists = { earth = -10, holy = 10, death = -10 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 60 } },
		{ element = "earth", damage = { 60, 135 }, chance = 15, radius = 2, effect = "small clouds" },
	},

	armor = 28, defense = 28, mitigation = 1.22,
	defenses = {
		{ hastens = { by = 0.3, lasts = 5 }, chance = 12, effect = "red magic" },
	},
})
