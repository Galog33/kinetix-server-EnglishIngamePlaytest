monster("Damaged Worker Golem", {
	health = 260, experience = 95, speed = 75,
	outfit = { look = 304 },
	race = "venom",
	corpse = 8887,
	light = { level = 3, color = 35 },
	prey = false,

	bestiary = {
		number = 524, class = "construct", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Factory Quarter.",
	},

	prefers = { nearest = 100 },
	avoids = { "fire", "energy" },

	says = {
		"Klonk klonk klonk",
		"Failure! Failure!",
		"Good morning citizen. How may I serve you?",
		"Target identified: Rat! Termination initiated!",
		"Rrrtttarrrttarrrtta",
		"Danger will...chrrr! Danger!",
		"Self-diagnosis failed.",
		"Aw... chhhrrr orders.",
	},

	loot = {
		{ "gold coin", chance = 68.81, count = 88 },
		{ 3091, chance = 0.57 }, -- sword ring
		{ "iron ore", chance = 0.4 },
		{ "nail", chance = 1.46 },
		{ "heavily rusted armor", chance = 0.79 },
		{ "gear crystal", chance = 0.2 },
	},

	resists = { physical = 10, energy = -5, earth = 50, ice = 10, holy = 50, death = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 45 } },
		{ element = "physical", damage = { 0, 45 }, chance = 15, range = 7, missile = "small stone" },
	},

	armor = 16, defense = 25, mitigation = 0.33,
	defenses = {
		{ heals = { 5, 11 }, chance = 10, effect = "blue magic" },
	},
})
