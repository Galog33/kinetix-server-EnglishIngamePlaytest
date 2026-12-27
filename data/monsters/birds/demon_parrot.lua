monster("Demon Parrot", {
	health = 360, experience = 225, speed = 160,
	outfit = { look = 217 },
	corpse = 6056,
	prey = false,

	bestiary = {
		number = 562, class = "bird", kills = { 50, 500, 1000 }, points = 25, stars = 3, occurrence = "uncommon",
		places = "Isle of Evil.",
	},

	retarget = { every = 5, chance = 20 },
	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },

	says = { "Your shhoooul will be mineee!" },
	shouts = {
		"ISHH THAT THE BESHHT YOU HAVE TO OFFERRR, TIBIANSHH?",
		"YOU ARRRRRE DOOMED!",
		"I SHHMELL FEEAARRR!",
		"MY SHHEED IS FEARRR AND MY HARRRVEST ISHH YOURRR SHHOUL!",
	},

	loot = {
		{ "gold coin", chance = 81.63, count = 99 },
	},

	resists = { ["life drain"] = 100, drown = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 100 }, every = 1.2 },
		{ drunk = 10, every = 1, chance = 30, length = 5, effect = "red sound" },
		{ element = "life drain", damage = { 25, 45 }, every = 1, chance = 30, range = 5, missile = "sudden death" },
		{ element = "life drain", damage = { 15, 45 }, every = 1, chance = 30, range = 1 },
	},

	armor = 18, defense = 18, mitigation = 0.48,
})
