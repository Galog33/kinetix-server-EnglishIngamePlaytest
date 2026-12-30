monster("The Shatterer", {
	description = "The Shatterer",
	health = 220000, experience = 58000, speed = 160,
	outfit = { look = 842, head = 77, body = 132, legs = 21, feet = 20 },
	race = "fire",
	corpse = 6068,

	boss = { number = 1165, rank = "bane" },

	retarget = { every = 5, chance = 8 },
	flees_below = 2500,

	says = { "STOMP! SHAKE! SHATTERER!!" },

	loot = {
		{ 7642, chance = 46.1, count = 10 }, -- great spirit potion
		{ 7643, chance = 46.1, count = 10 }, -- ultimate health potion
		{ 3031, chance = 30, count = 200 }, -- gold coin
		{ 238, chance = 23, count = 10 }, -- great mana potion
		{ 3030, chance = 12, count = 12 }, -- small ruby
		{ 3035, chance = 8, count = 10 }, -- platinum coin
		{ "small diamond", chance = 6.9 }, -- ASSUMED(15.40): the chance
		{ "shiny stone", chance = 4.7 }, -- ASSUMED(15.40): the chance
		{ "hammer of wrath", chance = 0.95 }, -- ASSUMED(15.40): the chance
		{ "abyss hammer", chance = 0.8 }, -- ASSUMED(15.40): the chance
	},

	resists = { physical = 10, energy = 100, earth = 100, fire = 100, ice = 10, holy = 10, death = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 200, 3000 } },
		{ element = "mana drain", damage = { 200, 1000 }, chance = 10, range = 7 },
		{ element = "physical", damage = { 400, 2000 }, every = 3, chance = 44, range = 7, missile = "whirling sword" },
		{ slows = { by = 0.4, lasts = 15 }, chance = 15, range = 7, missile = "throwing knife" },
		{ element = "ice", damage = { 0, 800 }, chance = 20, range = 7, radius = 7, effect = "big plants" },
	},

	armor = 55, defense = 65,
	defenses = {
		{ heals = { 400, 6000 }, every = 3, chance = 35, effect = "blue magic" },
		{ hastens = { by = 0.44, lasts = 6 }, every = 4, chance = 80, effect = "red magic" },
	},
})
