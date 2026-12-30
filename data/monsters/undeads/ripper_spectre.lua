monster("Ripper Spectre", {
	health = 3800, experience = 3500, speed = 190,
	outfit = { look = 1122, head = 81, body = 78, legs = 61, feet = 94 },
	corpse = 30026,

	bestiary = {
		number = 1724, class = "undead", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Haunted Cellar, Buried Cathedral",
	},

	retarget = false,
	steady = 70,
	avoids = { "fire", "energy" },

	loot = {
		{ "platinum coin", count = 5 },
		{ "great spirit potion", chance = 30.91, count = 2 },
		{ "two handed sword", chance = 16.5 },
		{ "terra rod", chance = 8.41 },
		{ "silver brooch", chance = 4.89 },
		{ "emerald bangle", chance = 4.85 },
		{ "twin hooks", chance = 4.53 },
		{ "springsprout rod", chance = 3.43 },
		{ "serpent sword", chance = 1.95 },
		{ 30083, chance = 1.89 }, -- green ectoplasm
		{ "coral brooch", chance = 1.33 },
		{ "assassin dagger", chance = 0.97 },
		{ "hexagonal ruby", chance = 0.8 },
		{ "spike sword", chance = 0.53 },
		{ "wyvern fang", chance = 0.12 },
		{ "stone skin amulet", chance = 0.0767 },
	},

	resists = { physical = 70, energy = -10, earth = 20, fire = -20 },
	reflects = { earth = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 370 } },
		{ element = "earth", damage = { 200, 425 }, chance = 18, radius = 4, effect = "green rings" },
		{ element = "physical", damage = { 350, 450 }, every = 2.8, chance = 25, radius = 3, effect = "blood" },
		{ element = "physical", damage = { 250, 375 }, every = 3.5, chance = 37, length = 3, spread = 2, effect = "groundshaker" },
	},

	armor = 69, defense = 69, mitigation = 3.03,
	defenses = {
		{ heals = { 150, 200 }, chance = 10, effect = "blue magic" },
	},
})
