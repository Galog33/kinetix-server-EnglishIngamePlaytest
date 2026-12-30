monster("Evil Sheep Lord", {
	health = 400, experience = 340, speed = 89,
	outfit = { look = 13 },
	corpse = 5994,
	prey = false,

	bestiary = {
		number = 556, class = "mammal", kills = { 50, 500, 1000 }, points = 25, stars = 3, occurrence = "uncommon",
		places = "Isle of Evil.",
	},

	retarget = { every = 2, chance = 20 },
	flees_below = 10,
	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },

	says = { "You can COUNT on us!", "Maeh!", "I feel you're getting sleepy! Maeh!" },

	loot = {
		{ "gold coin", chance = 75, count = 60 },
	},

	resists = { fire = -5 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 118 } },
		{ becomes = { monster = "Sheep", lasts = 4 }, every = 3, chance = 20, range = 7, effect = "blue magic", aim = "target" },
	},

	armor = 24, defense = 35, mitigation = 1.44,
	defenses = {
		{ heals = { 50, 100 }, chance = 20, effect = "blue magic" },
		{ becomes = { monster = "Werewolf", lasts = 3 }, every = 1.5, chance = 50, effect = "blue magic" },
	},

	summons = {
		most = 3,
		{ "Evil Sheep", chance = 30, most = X },
	},
})
