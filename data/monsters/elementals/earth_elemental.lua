monster("Earth Elemental", {
	health = 650, experience = 550, speed = 115,
	outfit = { look = 301 },
	race = "undead",
	corpse = 8105,
	illusionable = true, pushes_creatures = false,

	bestiary = {
		number = 458, class = "elemental", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Edron Earth Elemental Cave, Vandura Mountain, Deeper Banuta, Vengoth Castle, Robson Isle, Drillworm Caves, Crystal Grounds, Middle Spike.",
	},

	flees_below = 80, steady = 80,
	avoids = { "fire" },

	says = { "Stomp." },

	loot = {
		{ "gold coin", chance = 50, count = 30 },
		{ "gold coin", chance = 43, count = 100 },
		{ "lump of earth", chance = 20.46 },
		{ "earth arrow", chance = 20.16, count = 30 },
		{ "small stone", chance = 10, count = 10 },
		{ "blank rune", chance = 10 },
		{ 8894, chance = 5.16 }, -- heavily rusted armor
		{ "strong mana potion", chance = 1.91 },
		{ "clay lump", chance = 0.57 },
		{ 12600, chance = 0.47 }, -- coal
		{ "small topaz", chance = 0.462 },
		{ "might ring", chance = 0.0444 },
	},

	resists = { physical = 35, energy = 100, earth = 100, fire = -25, ice = 5, holy = 50, death = 40 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 110 } },
		{ element = "earth", damage = { 72, 105 }, chance = 10, range = 7, effect = "green rings", missile = "small earth" },
		{ element = "physical", damage = { 0, 100 }, chance = 10, range = 7, radius = 2, effect = "poff", missile = "large rock", aim = "target" },
		-- poison
		{ over_time = { condition = "poison", total = { 200, 260 }, every = 2 }, chance = 20, length = 6, effect = "big plants" },
		-- poison
		{ over_time = { condition = "poison", total = { 100, 140 }, every = 2 }, chance = 10, radius = 5, effect = "poison area", missile = "poison" },
		{ slows = { by = 0.33, lasts = 5 }, chance = 10, range = 5, effect = "small plants" },
	},

	armor = 45, defense = 25, mitigation = 1.22,
	defenses = {
		{ heals = { 60, 80 }, chance = 5, effect = "blue magic" },
	},
})
