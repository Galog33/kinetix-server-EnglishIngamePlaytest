monster("Tainted Soul", {
	health = 250, experience = 0, speed = 85,
	outfit = { look = 712 },
	race = "undead",
	corpse = 21977,
	illusionable = true, pushes_creatures = false, prey = false,

	bestiary = {
		number = 1137, class = "magical", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Tainted Caves in the Green Claw Swamp.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	distance = 7, flees_below = 115, steady = 15,
	avoids = { "fire", "energy", "poison" },

	says = { "*Crinkle*", "*Sizzle*" },

	loot = {
		{ "small ruby", chance = 1 },
	},

	resists = { physical = 50, energy = 20, holy = -10, death = 100 },
	immune = { "paralysis" },

	attacks = {
		{ "melee", damage = { 0, 10 } },
		{ element = "life drain", damage = { 15, 37 }, chance = 15, range = 1, effect = "red magic" },
	},

	armor = 10, defense = 10, mitigation = 0.72,
	defenses = {
		{ hastens = { by = 0.2, lasts = 5 }, chance = 15, effect = "red magic" },
		{ heals = { 15, 25 }, chance = 5, effect = "green magic" },
		{ invisible = 3, chance = 10, effect = "blue magic" },
	},
})
