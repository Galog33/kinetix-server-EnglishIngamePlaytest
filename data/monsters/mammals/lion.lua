monster("Lion", {
	health = 80, experience = 30, speed = 95,
	outfit = { look = 41 },
	corpse = 5986,
	mana = 320, summonable = true, convinceable = true, illusionable = true, pushes_items = false, pushes_creatures = false,

	bestiary = {
		number = 41, class = "mammal", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Jakundaf Desert, Darama, Arena Quarter, Venore Amazon Camp.",
	},

	prefers = { nearest = 100 },
	flees_below = 10,
	avoids = { "fire", "energy", "poison" },

	says = { "Groarrr!" },

	loot = {
		{ "meat", chance = 45, count = 4 },
		{ "ham", chance = 18.43, count = 2 },
		{ "lion's mane", chance = 1.4 },
	},

	resists = { earth = 20, ice = -15, holy = 20, death = -8 },

	attacks = {
		{ "melee", damage = { 0, 40 } },
	},

	armor = 6, defense = 10, mitigation = 0.52,
})
