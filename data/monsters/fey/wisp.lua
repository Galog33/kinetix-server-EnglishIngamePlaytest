monster("Wisp", {
	health = 115, experience = 0, speed = 81,
	outfit = { look = 294 },
	race = "undead",
	corpse = 6323,
	light = { level = 4, color = 204 },
	illusionable = true, pushes_creatures = false, prey = false,

	bestiary = {
		number = 462, class = "fey", kills = { 10, 100, 250 }, points = 5, stars = 1,
		places = "All around Tiquanda and Feyrist. Several groups of Wisps can be found in and around the forests north of Edron. West of Hardek. Inside the Cyclops Camp. North of the triple Wyvern spawn outside Kazordoon. West of Ab'Dendriel. West of Venore Amazon Camp. A few spawns around Venore, 2 spawn on the Formorgar Glacier, and on Krimhorn.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	distance = 7, flees_below = 115, steady = 15,
	avoids = { "fire", "energy", "poison" },

	says = { "Crackle!", "Tsshh" },

	loot = {
		{ "moon backpack", chance = 0.22 },
	},

	resists = { physical = 60, energy = 40, earth = 90, death = 100 },
	immune = { "paralysis" },

	attacks = {
		{ "melee", damage = { 0, 10 } },
		{ element = "life drain", damage = { 3, 7 }, chance = 15, range = 1, effect = "red magic" },
	},

	armor = 7, defense = 10, mitigation = 0.68,
	defenses = {
		{ hastens = { by = 0.2, lasts = 5 }, chance = 15, effect = "red magic" },
		{ heals = { 15, 25 }, chance = 5, effect = "green magic" },
		{ invisible = 3, chance = 10, effect = "blue magic" },
	},
})
