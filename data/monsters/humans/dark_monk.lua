monster("Dark Monk", {
	health = 190, experience = 145, speed = 115,
	outfit = { look = 225 },
	corpse = 18281,
	mana = 480, convinceable = true, illusionable = true,

	bestiary = {
		number = 225, class = "human", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Dark Cathedral, Vandura (Cult Cave), Foreigner Quarter.",
	},

	retarget = false,
	prefers = { nearest = 70, weakest = 20, most_harmful = 10 },
	avoids = { "fire", "energy", "poison" },

	says = { "You are no match to us!", "Your end has come!", "This is where your path will end!" },

	loot = {
		{ 2815, chance = 1.79 }, -- scroll
		{ "brown flask", chance = 0.38 },
		{ 2914, chance = 0.55 }, -- lamp
		{ "gold coin", chance = 14.6, count = 18 },
		{ 3050, chance = 0.12 }, -- power ring
		{ "life crystal", chance = 0.99 },
		{ "ankh", chance = 0.9 },
		{ "sandals", chance = 0.89 },
		{ "bread", chance = 20.55 },
		{ "mana potion", chance = 0.79 },
		{ "book of prayers", chance = 1.9 },
		{ "dark rosary", chance = 10.5 },
		{ "rope belt", chance = 6.666 },
		{ "safety pin", chance = 0.99 },
	},

	resists = { physical = -10, holy = -10, death = 40 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 100 } },
		{ element = "life drain", damage = { 20, 50 }, chance = 15, range = 1, effect = "red magic" },
	},

	armor = 22, defense = 25, mitigation = 1.13,
	defenses = {
		{ heals = { 25, 49 }, chance = 15, effect = "blue magic" },
		{ hastens = { by = 0.3, lasts = 6 }, chance = 15, effect = "red magic" },
	},
})
