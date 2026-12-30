monster("Bulltaur Brute", {
	description = "a Bulltaur Brute",
	health = 6560, experience = 4700, speed = 170,
	outfit = { look = 1717 },
	corpse = 44709,

	bestiary = {
		number = 2447, class = "humanoid", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Bulltaurs Lair",
	},

	retarget = { every = 2, chance = 10 },
	prefers = { nearest = 80, weakest = 10, most_harmful = 10 },

	says = { "It's hammer time!", "I'll do some downsizing!", "This will be a smash hit!!" },

	loot = {
		{ 3035, chance = 48.338, count = 33 },
		{ 44736, chance = 14.486 },
		{ 44738, chance = 12.495 },
		{ 9057, chance = 9.215, count = 3 },
		{ 44737, chance = 8.746 },
		{ 21175, chance = 2.655 },
		{ 3097, chance = 2.264 },
		{ 3048, chance = 1.289 },
		{ 3036, chance = 1.132 },
		{ 3041, chance = 0.859 },
		{ 3040, chance = 0.742 },
		{ 3322, chance = 0.625 },
		{ 32769, chance = 0.546 },
	},

	resists = { physical = 30, energy = -5, earth = -20, fire = 10, ice = 10, holy = -10 },
	immune = { "paralysis", "invisibility", "drunkenness" },

	attacks = {
		{ "melee", damage = { 170, 300 } },
		{ element = "physical", damage = { 450, 600 }, chance = 15, range = 3, radius = 1, effect = "slash", aim = "target" },
		{ element = "death", damage = { 400, 500 }, chance = 15, range = 3, radius = 1, effect = "death area", aim = "target" },
	},

	armor = 78, defense = 100, mitigation = 3.54,
})
