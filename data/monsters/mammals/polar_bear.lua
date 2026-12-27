monster("Polar Bear", {
	health = 85, experience = 28, speed = 78,
	outfit = { look = 42 },
	corpse = 5987,
	mana = 315, summonable = true, convinceable = true, illusionable = true, pushes_items = false, pushes_creatures = false,

	bestiary = {
		number = 42, class = "mammal", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Ice Islands.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 5,
	avoids = { "fire", "energy", "poison" },

	shouts = { "GROARRR!" },

	loot = {
		{ "meat", chance = 50.5, count = 4 },
		{ "ham", chance = 50.32, count = 2 },
		{ "polar bear paw", chance = 0.98 },
	},

	resists = { energy = -5, fire = 10, ice = 20, death = -10 },

	attacks = {
		{ "melee", damage = { 0, 30 } },
	},

	armor = 7, defense = 10, mitigation = 0.25,
})
