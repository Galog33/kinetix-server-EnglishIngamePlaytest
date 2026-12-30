-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Devoted Radiant Acolyte", {
	health = 39790, experience = 47820, speed = 260,
	outfit = { look = 1969, addons = 3 },
	corpse = 54419,
	prey = false,

	bestiary = {
		number = 2844, class = "human", kills = { 200, 2000, 5000 }, points = 100, stars = 5, occurrence = "uncommon",
		places = "Radiant Skyhold.",
	},

	resists = { physical = 5, energy = -10, earth = -5, fire = 40, ice = 10, holy = 5, death = 30 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1440 } },
		{ element = "holy", damage = { 1440, 2040 }, chance = 16, length = 4, spread = 3, effect = "holy area" },
		{ element = "ice", damage = { 1500, 2160 }, chance = 15, range = 7, radius = 3, effect = "ice area", missile = "ice", aim = "target" },
		{ element = "ice", damage = { 1440, 2040 }, chance = 13, length = 8, effect = "ice area" },
	},

	armor = 105, defense = 105, mitigation = 5.36,
	defenses = {
		{ heals = { 600, 1100 }, chance = 10, effect = "blue magic" },
	},
})
