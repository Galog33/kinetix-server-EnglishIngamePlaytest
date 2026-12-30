monster("Gargoyle", {
	health = 250, experience = 150, speed = 100,
	outfit = { look = 95 },
	race = "undead",
	corpse = 6027,
	illusionable = true,

	bestiary = {
		number = 95, class = "magical", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Meriana Gargoyle Cave, Ankrahmun Tombs, Mal'ouquah, Goroma, Deeper Banuta, Formorgar Mines, Vengoth, Farmine Mines, Upper Spike and Medusa Tower.",
	},

	prefers = { nearest = 70, most_harmful = 30 },
	flees_below = 30, steady = 70,
	avoids = { "fire", "energy" },

	says = {
		"Feel my claws, softskin.",
		"There is a stone in your shoe!",
		"Stone sweet stone.",
		"Harrrr harrrr!",
		"Chhhhhrrrrk!",
	},

	loot = {
		{ "gold coin", chance = 88, count = 30 },
		{ "small stone", chance = 15, count = 10 },
		{ "stone wing", chance = 11.73 },
		{ "potato", chance = 9.22, count = 2 },
		{ "strawberry", chance = 1.81, count = 5 },
		{ "morning star", chance = 1.47 },
		{ "battle shield", chance = 1.4 },
		{ 3012, chance = 1.08 }, -- wolf tooth chain
		{ "steel helmet", chance = 0.85 },
		{ "piece of marble rock", chance = 0.63 },
		{ "dark armor", chance = 0.3 },
		{ 3093, chance = 0.26 }, -- club ring
		{ "shiny stone", chance = 0.19 },
	},

	resists = { physical = 20, earth = 100, fire = -10, ["life drain"] = 100, death = 40 },

	attacks = {
		{ "melee", damage = { 0, 65 } },
	},

	armor = 26, defense = 25, mitigation = 1.22,
	defenses = {
		{ heals = { 5, 15 }, chance = 20, effect = "blue magic" },
	},
})
