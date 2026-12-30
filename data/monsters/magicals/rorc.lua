monster("Rorc", {
	health = 260, experience = 105, speed = 88,
	outfit = { look = 550 },
	corpse = 18906,
	mana = 540, convinceable = true,

	bestiary = {
		number = 978, class = "magical", kills = { 50, 500, 1000 }, points = 25, stars = 2,
		places = "South-west of Ulderek's Rock and in the Rorc version of the Forsaken Mine.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },

	says = { "Kroaaah!!", "Butak <crooooarck> bana zamar!", "Krrrooow truaaak kiiiii!" },

	loot = {
		{ "gold coin", chance = 73.64, count = 35 },
		{ "hatched rorc egg", chance = 12.67 },
		{ "rorc feather", chance = 12.52 },
		{ 3012, chance = 7.41 }, -- wolf tooth chain
		{ "plate shield", chance = 6.7 },
		{ "orcish axe", chance = 2.04 },
		{ "rorc egg", chance = 1.04 },
		{ "obsidian lance", chance = 0.93 },
	},

	resists = { energy = 20, earth = -10, holy = 10, death = -10 },

	attacks = {
		{ "melee", damage = { 0, 100 } },
	},

	armor = 13, defense = 25, mitigation = 0.8,
	defenses = {
		{ heals = { 40, 55 }, chance = 10 },
		{ hastens = { by = 0.3, lasts = 3 }, chance = 15, effect = "red magic" },
	},
})
