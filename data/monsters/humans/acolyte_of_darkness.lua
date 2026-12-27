monster("Acolyte of Darkness", {
	health = 325, experience = 200, speed = 90,
	outfit = { look = 9 },
	corpse = 18174,
	prey = false,

	bestiary = {
		number = 578, class = "human", kills = { 2, 3, 5 }, points = 30, stars = 2, occurrence = "very rare",
		places = "Drefia.",
	},

	prefers = { nearest = 100 },
	distance = 4,
	avoids = { "energy" },

	says = { "Mine is the power of the night!", "You can not hope to stop us all!", "The power of darkness is with me!" },

	loot = {
		{ "midnight shard", chance = 1.3 },
	},

	resists = { earth = 100, fire = 100, holy = -25, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 120 }, over_time = { condition = "poison", total = 160, every = 4 } },
		{ element = "death", damage = { 60, 120 }, chance = 20, range = 1, effect = "small clouds", missile = "death" },
		{ element = "earth", damage = { 65, 120 }, chance = 20, range = 7, effect = "poison area", missile = "poison" },
	},

	armor = 19, defense = 19, mitigation = 0.78,
	defenses = {
		{ heals = { 50, 80 }, chance = 25, effect = "blue magic" },
	},
})
