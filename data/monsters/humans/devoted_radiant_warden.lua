-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Devoted Radiant Warden", {
	health = 44275, experience = 51280, speed = 220,
	outfit = { look = 1964, addons = 1 },
	corpse = 54399,
	prey = false,

	bestiary = {
		number = 2840, class = "human", kills = { 200, 2000, 5000 }, points = 100, stars = 5, occurrence = "uncommon",
		places = "Radiant Skyhold.",
	},

	resists = { physical = 10, energy = -10, earth = -5, fire = 30, ice = 10, holy = -10, death = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1440 } },
		{ element = "physical", damage = { 1440, 2040 }, chance = 16, length = 4, spread = 3, effect = "slash" },
		{ element = "energy", damage = { 1500, 2160 }, chance = 15, range = 7, radius = 3, effect = "energy area", missile = "energy", aim = "target" },
		{ element = "energy", damage = { 1440, 2040 }, chance = 13, radius = 4, effect = "energy area" },
	},

	armor = 140, defense = 140, mitigation = 5.12,
})
