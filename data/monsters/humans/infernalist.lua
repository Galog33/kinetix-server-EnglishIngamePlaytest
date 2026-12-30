monster("Infernalist", {
	health = 3650, experience = 4000, speed = 115,
	outfit = { look = 130, head = 78, body = 76, legs = 94, feet = 39, addons = 2 },
	corpse = 18146,

	bestiary = {
		number = 529, class = "human", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Magician Quarter, Hero Cave, Demona, Fury Dungeon.",
	},

	prefers = { nearest = 100 },
	distance = 4, flees_below = 900, steady = 95,

	says = {
		"Nothing will remain but your scorched bones!",
		"Some like it hot!",
		"It's cooking time!",
		"Feel the heat of battle!",
	},

	loot = {
		{ "gold coin", chance = 56.5, count = 100 },
		{ "gold coin", chance = 40, count = 47 },
		{ "great mana potion", chance = 19.7 },
		{ "great health potion", chance = 19.2 },
		{ "raspberry", chance = 8.5, count = 5 },
		{ "skull staff", chance = 6.5 },
		{ "small enchanted ruby", chance = 4.25 },
		{ 3051, chance = 1.8 }, -- energy ring
		{ "red piece of cloth", chance = 1.42 },
		{ 9056, chance = 0.82 }, -- black skull
		{ "magic sulphur", chance = 0.6 },
		{ "royal tapestry", chance = 0.52 },
		{ "spellbook of mind control", chance = 0.37 },
		{ "red tome", chance = 0.3 },
		{ "magma boots", chance = 0.3 },
		{ "piggy bank", chance = 0.22 },
		{ "crystal of power", chance = 0.22 },
		{ "gold ingot", chance = 0.07 },
	},

	resists = { physical = -5, energy = 100, earth = 95, fire = 100, ice = -5, holy = 20, death = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 100 } },
		{ element = "fire", damage = { 65, 180 }, chance = 40, range = 7, effect = "burning", missile = "fire" },
		{ element = "fire", damage = { 90, 180 }, chance = 20, range = 7, radius = 3, effect = "fire area", missile = "fire", aim = "target" },
		{ element = "mana drain", damage = { 53, 120 }, chance = 20, range = 7, radius = 3, effect = "teleport", missile = "energy ball", aim = "target" },
		{ leaves = "fire field", chance = 15, range = 7, radius = 3, missile = "fire", aim = "target" },
		{ element = "fire", damage = { 150, 250 }, chance = 10, length = 8, effect = "fire attack" },
		{ element = "physical", damage = { 100, 150 }, chance = 5, radius = 2, effect = "explosion" },
	},

	armor = 33, defense = 15, mitigation = 1.82,
	defenses = {
		{ heals = { 60, 230 }, chance = 15, effect = "blue magic" },
		{ invisible = 10, chance = 15, effect = "blue magic" },
	},

	summons = {
		most = 1,
		{ "fire elemental", chance = 20 },
	},
})
