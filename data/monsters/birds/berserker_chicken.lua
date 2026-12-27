monster("Berserker Chicken", {
	health = 465, experience = 220, speed = 83,
	outfit = { look = 111 },
	corpse = 6042,
	pushes_items = false, prey = false,

	bestiary = {
		number = 561, class = "bird", kills = { 50, 500, 1000 }, points = 25, stars = 3, occurrence = "uncommon",
		places = "Isle of Evil.",
	},

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },

	says = { "Gokgoooook", "Cluck Cluck", "I will fill MY cushion with YOUR hair! CLUCK!" },

	loot = {
		{ "gold coin", chance = 50, count = 100 },
	},

	resists = { physical = -10, energy = 10, earth = 10, fire = 10, ["life drain"] = 100, drown = 100, ice = 10, holy = 10, death = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 200 }, every = 1.2 },
		{ element = "physical", damage = { 0, 100 }, chance = 30, range = 1 },
		{ element = "drown", damage = { 41, 70 }, chance = 15, effect = "explosion" },
	},

	armor = 12, defense = 12, mitigation = 0.28,
	defenses = {
		{ hastens = { by = 0.4, lasts = 8 }, every = 1, chance = 40, effect = "red magic" },
	},
})
