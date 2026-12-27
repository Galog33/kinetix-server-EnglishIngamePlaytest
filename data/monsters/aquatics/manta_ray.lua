monster("Manta Ray", {
	health = 680, experience = 125, speed = 84,
	outfit = { look = 449 },
	corpse = 13849,
	illusionable = true, pushes_items = false, prey = false,

	bestiary = {
		number = 779, class = "aquatic", kills = { 50, 500, 1000 }, points = 25, stars = 3, occurrence = "rare",
		places = "Fiehonja only in stage 3 in a large room.",
	},

	prefers = { nearest = 100 },
	steady = 95,

	says = { "Flap flap flap!" },

	loot = {
		{ "gold coin", chance = 63, count = 39 },
	},

	resists = { physical = 5, energy = -5, earth = 100, fire = 100, drown = 100, ice = 25 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 110 }, over_time = { condition = "poison", total = 120, every = 4 }, effect = "blood" },
		{ element = "energy", damage = { 75, 90 }, chance = 10, range = 7, effect = "energy hit", missile = "energy" },
		{ element = "energy", damage = { 50, 110 }, chance = 10, length = 4, effect = "energy hit" },
	},

	armor = 42, defense = 15, mitigation = 1.37,
})
