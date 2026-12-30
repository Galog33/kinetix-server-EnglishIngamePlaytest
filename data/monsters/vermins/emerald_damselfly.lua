monster("Emerald Damselfly", {
	health = 90, experience = 35, speed = 100,
	outfit = { look = 528 },
	race = "venom",
	corpse = 17426,

	bestiary = {
		number = 912, class = "vermin", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Venore Salamander Cave, Dryad Gardens.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },

	says = { "Bzzzzz!" },

	loot = {
		{ 3003, chance = 4.3 }, -- rope
		{ "gold coin", chance = 90, count = 18 },
		{ "arrow", chance = 7.57, count = 5 },
		{ "health potion", chance = 3.58 },
		{ "mana potion", chance = 3.55 },
		{ 51119, chance = 3.14 }, -- simple jo staff
		{ 17458, chance = 11.83 }, -- damselfly wing
		{ 17463, chance = 9.97 }, -- damselfly eye
	},

	attacks = {
		{ "melee", damage = { 0, 4 }, over_time = { condition = "poison", total = 10, every = 4 } },
		{ element = "earth", damage = { 0, 12 }, chance = 15, range = 7, missile = "poison" },
	},

	armor = 6, defense = 10, mitigation = 0.32,
	defenses = {
		{ heals = { 4, 10 }, chance = 10, effect = "blue magic" },
	},
})
