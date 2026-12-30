monster("Souleater", {
	health = 1100, experience = 1300, speed = 105,
	outfit = { look = 355 },
	race = "undead",
	corpse = 11675,
	light = { level = 3, color = 137 },

	bestiary = {
		number = 675, class = "undead", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Razzachai, Northern Zao Plantations, Souleater Mountains, Deeper Banuta.",
	},

	prefers = { nearest = 100 },
	steady = 80,
	avoids = { "fire", "energy", "poison" },

	says = { "Life is such a fickle thing!", "I will devour your soul.", "Souuuls!", "I will feed on you.", "Aaaahh" },

	loot = {
		{ "platinum coin", chance = 49.61, count = 6 },
		{ "gold coin", chance = 33.4, count = 100 },
		{ "gold coin", chance = 33.4, count = 100 },
		{ "lizard essence", chance = 15.25 },
		{ "ultimate health potion", chance = 9.4 },
		{ "great mana potion", chance = 8 },
		{ "ectoplasmic sushi", chance = 2 },
		{ "necrotic rod", chance = 0.98 },
		{ "wand of cosmic energy", chance = 0.91 },
		{ 6299, chance = 0.3 }, -- death ring
		{ 5884, chance = 0.14 }, -- spirit container
		{ "stone skin amulet", chance = 0.13 },
		{ "souleater trophy", chance = 0.02 },
	},

	resists = { physical = 60, energy = -10, fire = -10, ice = 50, holy = -10, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 210 } },
		{ element = "ice", damage = { 50, 100 }, range = 7, missile = "small ice" },
		{ "souleater drown", chance = 10 },
		{ "souleater wave", damage = { 100, 200 }, chance = 10 },
		{ element = "life drain", damage = { 30, 60 }, chance = 25, radius = 4, effect = "red magic" },
	},

	armor = 30, defense = 30, mitigation = 0.8,
	defenses = {
		{ invisible = 10, chance = 5, effect = "blue magic" },
		{ heals = { 120, 125 }, chance = 15, effect = "blue magic" },
	},
})
