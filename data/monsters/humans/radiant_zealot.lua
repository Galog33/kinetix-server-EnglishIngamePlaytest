-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Radiant Zealot", {
	health = 36500, experience = 35220, speed = 230,
	outfit = { look = 1968 },
	corpse = 54415,

	bestiary = {
		number = 2849, class = "human", kills = { 200, 2000, 5000 }, points = 100, stars = 5,
		places = "Radiant Ascendancy.",
	},

	says = { "All for the Light!", "Repent!", "No doubt can sway me!" },

	loot = {
		{ "loose prayer beads", chance = 2.97 },
	},

	resists = { physical = -15, energy = 40, earth = 10, fire = -5, ice = -5, holy = 20, death = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1200 } },
		{ element = "holy", damage = { 1200, 1700 }, chance = 16, length = 4, spread = 3, effect = "holy area" },
		{ element = "energy", damage = { 1250, 1800 }, chance = 15, range = 7, radius = 3, effect = "energy area", missile = "energy", aim = "target" },
		{ element = "energy", damage = { 1200, 1700 }, chance = 13, radius = 4, effect = "energy area" },
	},

	armor = 106, defense = 106, mitigation = 4.15,
})
