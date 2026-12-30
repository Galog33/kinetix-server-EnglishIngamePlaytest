-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Devoted Radiant Paragon", {
	health = 41400, experience = 50560, speed = 260,
	outfit = { look = 1966, addons = 1 },
	corpse = 54407,
	prey = false,

	bestiary = {
		number = 2842, class = "human", kills = { 200, 2000, 5000 }, points = 100, stars = 5, occurrence = "uncommon",
		places = "Radiant Skyhold.",
	},

	distance = 4,

	resists = { physical = 10, energy = -10, earth = -15, fire = 30, ice = 5, death = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1440 } },
		{ element = "physical", damage = { 1440, 2040 }, chance = 16, range = 7, effect = "slash", missile = "arrow" },
		{ element = "holy", damage = { 1500, 2160 }, chance = 15, range = 7, radius = 3, effect = "holy area", missile = "holy", aim = "target" },
		{ element = "holy", damage = { 1440, 2040 }, chance = 13, radius = 4, effect = "holy area" },
	},

	armor = 118, defense = 118, mitigation = 5.12,
})
