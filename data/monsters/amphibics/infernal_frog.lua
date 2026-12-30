monster("Infernal Frog", {
	health = 655, experience = 190, speed = 100,
	outfit = { look = 224 },
	corpse = 6079,
	prey = false,

	bestiary = {
		number = 563, class = "amphibic", kills = { 50, 500, 1000 }, points = 25, stars = 3, occurrence = "uncommon",
		places = "Isle of Evil, Drefia.",
	},

	prefers = { nearest = 100 },
	flees_below = 25,
	avoids = { "fire", "energy" },

	says = { "Ribbit!", "Ribbit! Ribbit!", "No Kisses for you!" },

	loot = {
		{ "gold coin", chance = 73.33, count = 65 },
	},

	resists = { earth = 100 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 20 }, effect = "blood" },
		{ element = "earth", damage = { 16, 32 }, chance = 30, missile = "poison" },
	},

	armor = 18, defense = 5, mitigation = 1.44,
	defenses = {
		{ hastens = { by = 0.4, lasts = 8 }, chance = 20, effect = "red magic" },
	},
})
