-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Radiant Acolyte", {
	health = 34600, experience = 32960, speed = 150,
	outfit = { look = 1969 },
	corpse = 54419,

	bestiary = {
		number = 2843, class = "human", kills = { 200, 2000, 5000 }, points = 100, stars = 5,
		places = "Radiant Skyhold.",
	},

	says = { "I will not falter!" },

	loot = {
		{ "book of faith", chance = 1.4 },
		{ "blank imbuement scroll", chance = 0.52 },
		{ "gilded bell", chance = 0.35 },
	},

	resists = { physical = 5, energy = -5, earth = -5, fire = 40, ice = 10, holy = 5, death = 30 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1200 } },
		{ element = "holy", damage = { 1200, 1700 }, chance = 16, length = 4, spread = 3, effect = "holy area" },
		{ element = "ice", damage = { 1250, 1800 }, chance = 15, range = 7, radius = 3, effect = "ice area", missile = "ice", aim = "target" },
		{ element = "ice", damage = { 1200, 1700 }, chance = 13, length = 8, effect = "ice area" },
	},

	armor = 95, defense = 95, mitigation = 4.87,
	defenses = {
		{ heals = { 500, 900 }, chance = 10, effect = "blue magic" },
	},
})
