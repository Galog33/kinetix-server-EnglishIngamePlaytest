monster("Dryad", {
	health = 310, experience = 190, speed = 115,
	outfit = { look = 137, head = 99, body = 41, legs = 5, feet = 102, addons = 3 },
	corpse = 18042,
	pushes_creatures = false, prey = false,

	bestiary = {
		number = 383, class = "fey", kills = { 2, 3, 5 }, points = 50, stars = 3, occurrence = "very rare",
		places = "Dryads appear in forest areas of Edron, Port Hope, Carlin and Cormaya during raids in June. There are 5 total waves, the initial one with the raid message and the rest every 15 minutes during next hour.",
	},

	distance = 4, flees_below = 10,
	avoids = { "fire", "energy" },

	says = { "Feel the wrath of mother Tibia!", "Defiler of nature!" },

	loot = {
		{ "gold coin", chance = 40, count = 20 },
	},

	resists = { energy = 30, earth = 100, fire = -20, ice = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 150 } },
		{ element = "physical", damage = { 0, 40 }, chance = 15, range = 7, missile = "throwing knife" },
	},

	armor = 15, defense = 10, mitigation = 1.26,
})
