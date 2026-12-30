monster("Dark Magician", {
	health = 325, experience = 185, speed = 90,
	outfit = { look = 133, head = 58, body = 95, legs = 51, feet = 131, addons = 2 },
	corpse = 18086,

	bestiary = {
		number = 371, class = "human", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Hero Cave (Edron), Magician Tower, Dark Cathedral and Yalahar Academy of Magic in Magician Quarter and a single one on The Witches' Cliff (only accessible during a quest).",
	},

	prefers = { nearest = 100 },
	distance = 4,
	avoids = { "fire", "energy", "poison" },

	says = { "Feel the power of my runes!", "Killing you gets expensive.", "My secrets are mine alone!", "Stand still!" },

	loot = {
		{ "gold coin", chance = 75.1, count = 55 },
		{ "health potion", chance = 12 },
		{ "mana potion", chance = 11.9 },
		{ "blank rune", chance = 10 },
		{ "strong health potion", chance = 3 },
		{ "strong mana potion", chance = 2.86 },
		{ "small enchanted amethyst", chance = 0.52 },
		{ "necrotic rod", chance = 0.29 },
		{ "reins", chance = 0.02 },
	},

	resists = { energy = 20, earth = 20, fire = 10, ice = 10, holy = 20, death = -5 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 40 } },
		{ element = "fire", damage = { 5, 40 }, chance = 20, range = 7, missile = "fire" },
		{ element = "energy", damage = { 20, 30 }, chance = 15, range = 7, missile = "energy" },
	},

	armor = 15, defense = 15, mitigation = 1.01,
	defenses = {
		{ heals = { 60, 80 }, chance = 20, effect = "green magic" },
		{ invisible = 10, chance = 10, effect = "blue magic" },
	},
})
