monster("Massive Earth Elemental", {
	health = 1330, experience = 1100, speed = 185,
	outfit = { look = 285 },
	race = "undead",
	corpse = 8105,
	pushes_creatures = false,

	bestiary = {
		number = 455, class = "elemental", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Forbidden Lands, on top of a hill in the northern part of the Arena and Zoo Quarter, Lower Spike, Truffels Garden and Mushroom Gardens.",
	},

	steady = 80,
	avoids = { "fire", "energy" },

	loot = {
		{ "small stone", chance = 25.28, count = 10 },
		{ "gold coin", chance = 32, count = 100 },
		{ "gold coin", chance = 32, count = 100 },
		{ "gold coin", chance = 32, count = 41 },
		{ "stone skin amulet", chance = 0.98 },
		{ "protection amulet", chance = 1.58 },
		{ 3097, chance = 2.79 }, -- dwarven ring
		{ "diamond sceptre", chance = 0.15 },
		{ "terra amulet", chance = 0.5 },
		{ 8895, chance = 3.3 }, -- rusted armor
		{ "small topaz", chance = 5.28, count = 2 },
		{ "lump of earth", chance = 40.68 },
		{ "clay lump", chance = 0.48 },
		{ 12600, chance = 0.43 }, -- coal
	},

	resists = { physical = 20, energy = 90, earth = 100, fire = -15, ice = 15, holy = 50, death = 45 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 110 } },
		{ element = "earth", damage = { 99, 145 }, chance = 10, range = 7, effect = "green rings", missile = "small earth" },
		{ element = "physical", damage = { 95, 169 }, chance = 10, range = 7, radius = 2, effect = "poff", missile = "large rock", aim = "target" },
		-- poison
		{ over_time = { condition = "poison", total = { 300, 320 }, every = 2 }, chance = 15, length = 6, effect = "big plants" },
		-- poison
		{ over_time = { condition = "poison", total = { 200, 220 }, every = 2 }, chance = 10, radius = 5, effect = "poison area", missile = "poison" },
		{ slows = { by = 0.33, lasts = 5 }, chance = 20, range = 5, effect = "small plants" },
	},

	armor = 60, defense = 35, mitigation = 1.04,
	defenses = {
		{ heals = { 150, 180 }, chance = 5, effect = "blue magic" },
	},
})
