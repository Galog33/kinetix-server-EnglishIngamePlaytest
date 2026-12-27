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
		{ 3012, chance = 1.48 }, -- wolf tooth chain
		{ "gold coin", chance = 88, count = 30 },
		{ 3093, chance = 0.26 }, -- club ring
		{ "morning star", chance = 2.15 },
		{ "steel helmet", chance = 0.85 },
		{ "dark armor", chance = 0.3 },
		{ "battle shield", chance = 1 },
		{ "strawberry", chance = 1.81, count = 5 },
		{ "potato", chance = 9.22, count = 2 },
		{ "stone wing", chance = 11.73 },
		{ "shiny stone", chance = 0.19 },
		{ "piece of marble rock", chance = 0.63 },
	},

	resists = { physical = 20, earth = 100, fire = -10, ["life drain"] = 100, death = 40 },

	attacks = {
		{ "melee", damage = { 0, 65 } },
	},

	armor = 26, defense = 25, mitigation = 0.78,
	defenses = {
		{ heals = { 5, 15 }, chance = 20, effect = "blue magic" },
	},
})
