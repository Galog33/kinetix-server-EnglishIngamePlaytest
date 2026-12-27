monster("Ghoulish Hyaena", {
	health = 400, experience = 195, speed = 102,
	outfit = { look = 94 },
	corpse = 6026,
	pushable = true, pushes_creatures = false, prey = false,

	bestiary = {
		number = 704, class = "undead", kills = { 50, 500, 1000 }, points = 25, stars = 3, occurrence = "rare",
		places = "Horestis Tomb.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 30,
	avoids = { "fire", "energy" },

	says = { "Grawrrr!!", "Hoouu!" },

	loot = {
		{ "small ruby", chance = 2.7, count = 2 },
		{ "gold coin", chance = 89, count = 40 },
		{ "meat", chance = 51.06, count = 3 },
		{ "worm", chance = 65, count = 7 },
		{ "health potion", chance = 19.84 },
	},

	resists = { physical = -5, earth = 60, fire = -15, holy = -10, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 112 }, over_time = { condition = "poison", total = 10, every = 4 } }, -- poison
		{ "ghoulish hyaena wave", chance = 15 },
	},

	armor = 21, defense = 20, mitigation = 0.8,
	defenses = {
		{ hastens = { by = 3, lasts = 2 }, chance = 15 },
	},
})
