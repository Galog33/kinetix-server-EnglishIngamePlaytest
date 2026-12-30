-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Radiant Inquisitor", {
	health = 34800, experience = 32460, speed = 215,
	outfit = { look = 1967 },
	corpse = 54411,

	bestiary = {
		number = 2847, class = "human", kills = { 200, 2000, 5000 }, points = 100, stars = 5,
		places = "Radiant Ascendancy.",
	},

	distance = 4,

	says = { "You are flawed!", "This place will be cleansed of you!" },

	loot = {
		{ "golden belt", chance = 9.84 },
		{ "blue quiver", chance = 9.02 },
	},

	resists = { physical = -10, energy = 20, earth = 5, fire = -5, ice = -10, holy = 25, death = -5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1200 } },
		{ element = "physical", damage = { 1200, 1700 }, chance = 16, range = 7, effect = "slash", missile = "arrow" },
		{ element = "holy", damage = { 1250, 1800 }, chance = 15, range = 7, radius = 3, effect = "holy area", missile = "holy", aim = "target" },
		{ element = "holy", damage = { 1200, 1700 }, chance = 13, radius = 4, effect = "holy area" },
	},

	armor = 110, defense = 110, mitigation = 4.63,
})
