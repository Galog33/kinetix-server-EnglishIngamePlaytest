monster("Mutated Tiger", {
	health = 1100, experience = 750, speed = 100,
	outfit = { look = 318 },
	corpse = 8999,
	illusionable = true,

	bestiary = {
		number = 516, class = "mammal", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Alchemist Quarter, Arena and Zoo Quarter (Inside with other mutated creatures), Muggy Plains, Souleater Mountains and Northern Zao Plantations.",
	},

	prefers = { nearest = 100 },
	flees_below = 100,

	shouts = { "GRAAARRRRRR", "CHHHHHHHHHHH" },

	loot = {
		{ "gold coin", chance = 50, count = 100 },
		{ "gold coin", chance = 50, count = 5 },
		{ 3052, chance = 5.58 }, -- life ring
		{ "guardian shield", chance = 0.38 },
		{ "meat", chance = 29.5, count = 2 },
		{ "angelic axe", chance = 0.44 },
		{ "glorious axe", chance = 0.87 },
		{ "strong health potion", chance = 6 },
		{ "silky tapestry", chance = 0.73 },
		{ "striped fur", chance = 20.13 },
		{ "sabretooth", chance = 10.6 },
	},

	resists = { energy = 20, earth = 80, fire = 20, ice = 20, death = -5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 150 } },
		{ element = "physical", damage = { 0, 200 }, chance = 20, length = 5, spread = 3, effect = "blocked hit" },
	},

	armor = 25, defense = 25, mitigation = 0.99,
	defenses = {
		{ invisible = 10, chance = 10, effect = "blue magic" },
		{ heals = { 150, 300 }, chance = 10, effect = "blue magic" },
	},
})
