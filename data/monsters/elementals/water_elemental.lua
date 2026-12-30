monster("Water Elemental", {
	health = 550, experience = 650, speed = 115,
	outfit = { look = 286 },
	race = "undead",
	corpse = 9582,
	light = { level = 3, color = 143 },
	illusionable = true,

	bestiary = {
		number = 236, class = "elemental", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Water Elemental Cave in Port Hope, Water Elemental Dungeon, Deeper Banuta, Malada, Ramoa, Talahu, Folda (7 spawn on the 3rd floor), Water Elemental Cave in Outlaw Camp (only during the Down the Drain Mini World Change), Krailos Steppe underwater cave.",
	},

	avoids = { "energy" },

	says = { "Splish splash" },

	loot = {
		{ "gold coin", count = 100 },
		{ "platinum coin", chance = 25 },
		{ 3578, chance = 20 }, -- fish
		{ "strong health potion", chance = 10 },
		{ "strong mana potion", chance = 10 },
		{ "small diamond", chance = 2.5 },
		{ "small emerald", chance = 2.5, count = 2 },
		{ "might ring", chance = 1.33 },
		{ "green perch", chance = 1.05 },
		{ 3051, chance = 0.95 }, -- energy ring
		{ "rainbow trout", chance = 0.94 },
		{ 3052, chance = 0.93 }, -- life ring
	},

	resists = { physical = 30, energy = -25, earth = 100, fire = 100, ["life drain"] = 100, drown = 100, ice = 100, holy = 50, death = 50 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 160 }, over_time = { condition = "poison", total = 60, every = 4 } },
		{ element = "drown", damage = { 125, 235 }, chance = 10, range = 7, radius = 2, effect = "energy loss", aim = "target" },
		{ element = "ice", damage = { 88, 150 }, chance = 20, range = 7, missile = "small ice" },
		-- poison
		{ over_time = { condition = "poison", total = { 225, 260 }, every = 2 }, chance = 15, radius = 5, effect = "poison area" },
	},

	armor = 37, defense = 20, mitigation = 1.39,
	defenses = {
		{ heals = { 50, 80 }, chance = 5, effect = "blue magic" },
		{ hastens = { by = 0.3, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
