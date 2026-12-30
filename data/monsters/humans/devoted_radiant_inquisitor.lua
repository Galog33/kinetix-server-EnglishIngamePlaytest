-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Devoted Radiant Inquisitor", {
	health = 40020, experience = 47050, speed = 215,
	outfit = { look = 1967, addons = 3 },
	corpse = 54411,
	prey = false,

	bestiary = {
		number = 2848, class = "human", kills = { 200, 2000, 5000 }, points = 100, stars = 5, occurrence = "uncommon",
		places = "Radiant Ascendancy.",
	},

	distance = 4,

	loot = {
		{ "golden belt", chance = 6.67 },
		{ "blue quiver", chance = 3.33 },
		{ "cloud familiar", chance = 1.67 },
	},

	resists = { physical = -10, energy = 25, earth = 10, fire = -5, ice = -5, holy = 25, death = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1440 } },
		{ element = "physical", damage = { 1440, 2040 }, chance = 16, range = 7, effect = "slash", missile = "arrow" },
		{ element = "holy", damage = { 1500, 2160 }, chance = 15, range = 7, radius = 3, effect = "holy area", missile = "holy", aim = "target" },
		{ element = "holy", damage = { 1440, 2040 }, chance = 13, radius = 4, effect = "holy area" },
	},

	armor = 120, defense = 120, mitigation = 6.1,
})
