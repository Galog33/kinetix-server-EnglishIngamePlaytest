monster("Jellyfish", {
	health = 55, experience = 0, speed = 84,
	outfit = { look = 452 },
	race = "undead",
	corpse = 13857,
	light = { level = 5, color = 65 },
	illusionable = true, pushes_items = false, prey = false,

	bestiary = {
		number = 781, class = "aquatic", kills = { 25, 250, 500 }, points = 15, stars = 2, occurrence = "uncommon",
		places = "Fiehonja, Krailos Steppe underwater cave.",
	},

	flees_below = 15,
	steady = 80,
	avoids = { "energy" },

	says = { "Luuurrrp!" },

	loot = {
		{ "shrimp", chance = 8.333, count = 2 },
	},

	resists = { physical = -5, energy = -5, earth = 100, fire = 100, drown = 100 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 10 }, effect = "blood" },
	},

	armor = 11, defense = 10, mitigation = 0.48,
	defenses = {
		{ invisible = 10, chance = 15 },
	},
})
