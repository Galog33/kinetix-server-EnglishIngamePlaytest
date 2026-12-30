monster("Death Priest", {
	health = 800, experience = 750, speed = 102,
	outfit = { look = 99 },
	race = "undead",
	corpse = 12840,
	prey = false,

	bestiary = {
		number = 710, class = "undead", kills = { 50, 500, 1000 }, points = 25, stars = 3, occurrence = "rare",
		places = "Horestis Tomb.",
	},

	prefers = { nearest = 80, weakest = 10, most_harmful = 10 },
	steady = 70,
	avoids = { "fire" },

	says = { "Flee and repent!", "For the spirits!", "Join your ancestors in the spiritworld!", "Only true belivers may enter!" },

	loot = {
		{ "gold coin", chance = 70, count = 144 },
		{ 12482, chance = 27 }, -- hieroglyph banner
		{ "health potion", chance = 15 },
		{ "mana potion", chance = 15 },
		{ "scarab coin", chance = 10, count = 3 },
		{ "orichalcum pearl", chance = 6, count = 4 },
		{ 3059, chance = 5.29 }, -- spellbook
		{ "white pearl", chance = 3 },
		{ 3098, chance = 1 }, -- ring of healing
		{ "stone skin amulet", chance = 0.0188 },
	},

	resists = { energy = 80, earth = 100, holy = -20, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 80 } },
		{ element = "death", damage = { 120, 250 }, chance = 20, range = 7, effect = "death area", missile = "death" },
	},

	armor = 38, defense = 20, mitigation = 2.04,
	defenses = {
		{ heals = { 80, 200 }, chance = 20, effect = "blue magic" },
	},
})
