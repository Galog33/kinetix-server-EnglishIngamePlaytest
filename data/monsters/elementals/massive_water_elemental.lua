monster("Massive Water Elemental", {
	health = 1250, experience = 1100, speed = 215,
	outfit = { look = 11 },
	race = "undead",
	corpse = 9582,
	light = { level = 4, color = 143 },

	bestiary = {
		number = 279, class = "elemental", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Calassa, Frozen Trench, Water Elemental Dungeon through the water channels, before Zugurosh in The Inquisition Quest.",
	},

	avoids = { "energy" },

	loot = {
		{ "gold coin", chance = 99.7, count = 100 },
		{ 3578, chance = 40, count = 2 }, -- fish
		{ "platinum coin", chance = 29.2, count = 2 },
		{ "great mana potion", chance = 10.4 },
		{ "great health potion", chance = 10 },
		{ "small diamond", chance = 5.75, count = 2 },
		{ "small emerald", chance = 4.39, count = 2 },
		{ "green perch", chance = 1.59 },
		{ "rainbow trout", chance = 1.34 },
		{ 3052, chance = 1 }, -- life ring
		{ 3051, chance = 0.91 }, -- energy ring
		{ "might ring", chance = 0.601 },
	},

	resists = { physical = 40, energy = -25, earth = 100, fire = 100, drown = 100, ice = 100, holy = 50, death = 50 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 220 }, over_time = { condition = "poison", total = 300, every = 4 } },
		{ element = "drown", damage = { 330, 450 }, chance = 15, range = 7, radius = 2, effect = "energy loss", aim = "target" },
		{ element = "ice", damage = { 170, 210 }, chance = 20, range = 7, missile = "small ice" },
		-- poison
		{ over_time = { condition = "poison", total = { 355, 420 }, every = 2 }, chance = 20, radius = 5, effect = "poison area" },
	},

	armor = 45, defense = 25, mitigation = 2.09,
	defenses = {
		{ heals = { 120, 250 }, chance = 5, effect = "blue magic" },
	},
})
