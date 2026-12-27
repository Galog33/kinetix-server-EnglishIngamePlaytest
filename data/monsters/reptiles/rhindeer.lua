monster("Rhindeer", {
	health = 8650, experience = 5600, speed = 160,
	outfit = { look = 1606 },
	corpse = 42230,
	illusionable = true,

	bestiary = {
		number = 2342, class = "humanoid", kills = { 100, 1000, 2500 }, points = 50, stars = 4, occurrence = "uncommon",
		places = "Ingol",
	},

	prefers = { nearest = 100 },
	flees_below = 200,

	says = { "Harrumph!!", "Destroy!", "Snort!" },

	loot = {
		{ "platinum coin", chance = 60.698, count = 30 },
		{ "brown crystal splinter", chance = 9.702, count = 4 },
		{ "rhindeer antlers", chance = 5.057 },
		{ "rainbow quartz", chance = 4.15, count = 2 },
		{ "great mana potion", chance = 2.243, count = 4 },
		{ "titan axe", chance = 2.075 },
		{ "yellow gem", chance = 1.579 },
		{ "knight armor", chance = 1.159 },
		{ "violet gem", chance = 1.008 },
		{ 23543, chance = 0.748 }, -- collar of green plasma
		{ "heavy mace", chance = 0.252 },
		{ "mastermind shield", chance = 0.336 },
		{ 3053, chance = 0.58 }, -- time ring
	},

	resists = { energy = 5, earth = 20, fire = -10, holy = -5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 471 } },
		{ element = "physical", damage = { 265, 415 }, chance = 20, range = 3, radius = 4, effect = "explosion hit", aim = "target" },
		{ element = "earth", damage = { 325, 400 }, chance = 30, range = 7, missile = "poison arrow" },
		{ element = "physical", damage = { 265, 411 }, chance = 30, range = 1, radius = 4, effect = "explosion" },
		{ element = "physical", damage = { 200, 300 }, chance = 20, range = 2, effect = "groundshaker" },
	},

	armor = 68, defense = 50,
})
