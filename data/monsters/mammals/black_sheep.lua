monster("Black Sheep", {
	health = 20, experience = 0, speed = 58,
	outfit = { look = 13 },
	corpse = 5994,
	pushes_items = false, pushable = true, mana = 250, summonable = true, convinceable = true, illusionable = true, hostile = false, pushes_creatures = false, prey = false,

	bestiary = {
		number = 13, class = "mammal", kills = { 10, 100, 250 }, points = 5, stars = 1, occurrence = "uncommon",
		places = "Femor Hills, cultist cave in Liberty Bay, Drefia.",
	},

	retarget = { every = 4, chance = 20 },
	prefers = { nearest = 100 },
	flees_below = 20,
	avoids = { "fire", "energy", "poison" },

	says = { "Maeh" },

	loot = {
		{ "meat", chance = 42.5, count = 5 },
		{ "black wool", chance = 1 },
	},

	resists = { fire = -5 },

	armor = 1, defense = 5, mitigation = 0.08,
})
