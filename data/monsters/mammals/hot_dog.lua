monster("Hot Dog", {
	health = 505, experience = 190, speed = 75,
	outfit = { look = 32 },
	corpse = 5971,
	pushable = true, prey = false,

	bestiary = {
		number = 557, class = "mammal", kills = { 50, 500, 1000 }, points = 25, stars = 3, occurrence = "uncommon",
		places = "Isle of Evil.",
	},

	retarget = false,
	flees_below = 10,
	prefers = { nearest = 100 },
	avoids = { "energy", "poison" },

	says = { "Wuff Wuff", "Grrr Wuff", "Show me how good you are without some rolled newspaper!" },

	loot = {
		{ "gold coin", chance = 73.5, count = 75 },
	},

	resists = { fire = 100, ["life drain"] = 100, drown = 100 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 55 }, every = 1.2 },
		{ "hot dog wave", damage = { 30, 60 }, chance = 30 },
		{ element = "fire", damage = 50, every = 1, chance = 30, range = 7, effect = "fire attack" },
	},

	armor = 24, defense = 2, mitigation = 1.14,
})
