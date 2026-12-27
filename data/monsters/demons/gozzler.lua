monster("Gozzler", {
	health = 240, experience = 180, speed = 120,
	outfit = { look = 313 },
	race = "undead",
	corpse = 9024,
	mana = 800, summonable = true, illusionable = true,

	bestiary = {
		number = 523, class = "demon", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Magician Quarter, cave in Beregar, Farmine Mines.",
	},

	steady = 70,
	avoids = { "fire", "energy", "poison" },

	says = { "Huhuhuhuuu!", "Let the fun begin!", "Yihahaha!", "I'll bite you! Nyehehehe!", "Nyarnyarnyarnyar." },

	loot = {
		{ "brown flask", chance = 8.75 },
		{ "small sapphire", chance = 0.36 },
		{ "gold coin", chance = 52.5, count = 70 },
		{ 3097, chance = 0.19 }, -- dwarven ring
		{ "battle axe", chance = 3.1 },
		{ "sabre", chance = 8.25 },
		{ "morning star", chance = 5 },
		{ "serpent sword", chance = 0.25 },
		{ "clerical mace", chance = 0.9 },
		{ "plate shield", chance = 10 },
	},

	resists = { physical = -5, holy = 50, death = 50 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 110 } },
		{ element = "life drain", damage = { 32, 135 }, chance = 15, range = 1 },
	},

	armor = 25, defense = 15, mitigation = 1.37,
	defenses = {
		{ heals = { 30, 50 }, chance = 10, effect = "blue magic" },
		{ hastens = { by = 0.21, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
