-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Devoted Radiant Zealot", {
	health = 41980, experience = 50500, speed = 230,
	outfit = { look = 1968, addons = 3 },
	corpse = 54415,
	prey = false,

	bestiary = {
		number = 2850, class = "human", kills = { 200, 2000, 5000 }, points = 100, stars = 5, occurrence = "uncommon",
		places = "Radiant Ascendancy.",
	},

	loot = {
		{ "loose prayer beads", chance = 3.51 },
		{ "etcher", chance = 1.75 },
		{ "cloud familiar", chance = 1.17 },
	},

	resists = { physical = -15, energy = 40, earth = 10, fire = -5, ice = -5, holy = 20, death = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1440 } },
		{ element = "holy", damage = { 1440, 2040 }, chance = 16, length = 4, spread = 3, effect = "holy area" },
		{ element = "energy", damage = { 1500, 2160 }, chance = 15, range = 7, radius = 3, effect = "energy area", missile = "energy", aim = "target" },
		{ element = "energy", damage = { 1440, 2040 }, chance = 13, radius = 4, effect = "energy area" },
	},

	armor = 106, defense = 106, mitigation = 4.63,
})
