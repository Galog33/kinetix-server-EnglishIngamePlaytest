-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Devoted Radiant Templar", {
	health = 42550, experience = 49900, speed = 220,
	outfit = { look = 1965, addons = 3 },
	corpse = 54403,
	prey = false,

	bestiary = {
		number = 2846, class = "human", kills = { 200, 2000, 5000 }, points = 100, stars = 5, occurrence = "uncommon",
		places = "Radiant Ascendancy.",
	},

	loot = {
		{ "ceremonial bowl", chance = 5.56 },
		{ "cloud familiar", chance = 1.23 },
	},

	resists = { physical = 5, energy = 20, earth = 5, fire = -10, ice = -10, holy = 25, death = -5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1440 } },
		{ element = "energy", damage = { 1440, 2040 }, chance = 16, length = 4, spread = 3, effect = "energy area" },
		{ element = "holy", damage = { 1500, 2160 }, chance = 15, range = 7, radius = 3, effect = "holy area", missile = "holy", aim = "target" },
		{ element = "holy", damage = { 1440, 2040 }, chance = 13, radius = 4, effect = "holy area" },
	},

	armor = 135, defense = 135, mitigation = 5.36,
})
