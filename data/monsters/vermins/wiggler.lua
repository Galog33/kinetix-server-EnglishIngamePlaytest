monster("Wiggler", {
	health = 1200, experience = 900, speed = 180,
	outfit = { look = 510 },
	race = "venom",
	corpse = 16193,
	pushes_creatures = false,

	bestiary = {
		number = 899, class = "vermin", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Can be found in Truffels Garden as well as the Mushroom Gardens.",
	},

	prefers = { nearest = 70, most_harmful = 30 },
	flees_below = 359,
	avoids = { "fire", "energy" },

	says = { "Zzzrp", "Crick! Crick!" },

	loot = {
		{ "gold coin", count = 100 },
		{ "crystalline arrow", chance = 15.54, count = 5 },
		{ "drill bolt", chance = 15.26, count = 5 },
		{ "platinum coin", chance = 14.79, count = 12 },
		{ "white mushroom", chance = 7.142, count = 5 },
		{ "strong mana potion", chance = 5.25 },
		{ "strong health potion", chance = 4.93 },
		{ "green crystal splinter", chance = 3.6 },
		{ "yellow piece of cloth", chance = 2.16 },
		{ "blue piece of cloth", chance = 2.08 },
		{ "green crystal fragment", chance = 2.07 },
		{ "serpent sword", chance = 1.36 },
		{ "black shield", chance = 1.32 },
		{ "terra rod", chance = 0.85 },
		{ "green piece of cloth", chance = 0.804 },
	},

	resists = { energy = 5, earth = 100, fire = -5, death = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 200 }, over_time = { condition = "poison", total = 500, every = 4 } },
		{ element = "earth", damage = { 180, 270 }, chance = 10, length = 4, spread = 3, effect = "poison hit" },
		-- poison
		{ over_time = { condition = "poison", total = { 160, 200 }, every = 2 }, chance = 10, range = 7, effect = "small plants", missile = "poison arrow" },
		{ slows = { by = 0.7, lasts = 30 }, chance = 15, length = 3, spread = 2, effect = "hit area" },
	},

	armor = 52, defense = 15, mitigation = 2.31,
	defenses = {
		{ hastens = { by = 0.51, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
