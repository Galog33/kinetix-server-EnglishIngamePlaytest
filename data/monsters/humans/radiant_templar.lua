-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Radiant Templar", {
	health = 37000, experience = 34520, speed = 220,
	outfit = { look = 1965 },
	corpse = 54403,

	bestiary = {
		number = 2845, class = "human", kills = { 200, 2000, 5000 }, points = 100, stars = 5,
		places = "Radiant Ascendancy.",
	},

	says = { "My conviction shall be my shield!", "You shall not pass!", "We will stand firm!" },

	loot = {
		{ "ceremonial bowl", chance = 5.52 },
	},

	resists = { physical = 5, energy = 20, earth = 5, fire = -10, ice = -10, holy = 25, death = -5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1200 } },
		{ element = "energy", damage = { 1200, 1700 }, chance = 16, length = 4, spread = 3, effect = "energy area" },
		{ element = "holy", damage = { 1250, 1800 }, chance = 15, range = 7, radius = 3, effect = "holy area", missile = "holy", aim = "target" },
		{ element = "holy", damage = { 1200, 1700 }, chance = 13, radius = 4, effect = "holy area" },
	},

	armor = 125, defense = 125, mitigation = 4.87,
})
