monster("Floating Savant", {
	health = 8000, experience = 8000, speed = 165,
	outfit = { look = 1063, head = 113, body = 94, legs = 78, feet = 78 },
	race = "undead",
	corpse = 28598,

	bestiary = {
		number = 1637, class = "demon", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "The Extension Site",
	},

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },
	avoids = { "energy", "poison" },

	says = { "tssooosh tsoooosh tssoooosh!", "We didn't stop the fire!" },

	loot = {
		{ "small enchanted ruby", chance = 10, count = 5 },
		{ "red crystal fragment", chance = 10, count = 2 },
		{ 3039, chance = 10, count = 3 }, -- red gem
		{ "red piece of cloth", chance = 10, count = 3 },
		{ "flask of demonic blood", chance = 12, count = 5 },
		{ "demonic essence", chance = 10, count = 5 },
		{ 3456, chance = 10 }, -- pick
		{ "sample of monster blood", chance = 10, count = 5 },
	},

	resists = { fire = 100, ice = -10, death = 50 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 100, 200 } },
		{ element = "fire", damage = { 390, 480 }, chance = 15, range = 7, missile = "fire" },
		{ element = "energy", damage = { 390, 480 }, chance = 14, range = 7, missile = "energy" },
		{ element = "fire", damage = { 300, 400 }, chance = 12, radius = 3, effect = "explosion" },
		{ element = "fire", damage = { 490, 630 }, chance = 10, length = 4, effect = "burning" },
	},

	armor = 74, defense = 40, mitigation = 1.96,

	summons = {
		most = 1,
		{ "Lava Lurker Attendant", chance = 70 },
	},
})
