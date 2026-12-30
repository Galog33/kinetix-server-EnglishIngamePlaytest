monster("Dire Penguin", {
	health = 173, experience = 119, speed = 87,
	outfit = { look = 250 },
	corpse = 7334,
	pushes_creatures = false, prey = false,

	bestiary = {
		number = 335, class = "bird", kills = { 1, 3, 5 }, points = 30, stars = 2, occurrence = "very rare",
		places = "Any place with penguins like, Formorgar Glacier, Helheim, Tyrsung or Svargrond. Known spawn locations: west of Svargrond, up the Formorgar Glacier.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	steady = 95,
	avoids = { "fire", "energy", "poison" },

	says = { "Grrrrrr" },

	loot = {
		{ "gold coin", chance = 78.26, count = 10 },
		{ 3578, chance = 11.04, count = 3 }, -- fish
		{ "green perch", chance = 6.2 },
		{ 3580, chance = 5.9 }, -- northern pike
		{ "rainbow trout", chance = 4.8 },
		{ "dragon hammer", chance = 4.5 }, -- ASSUMED(15.40): the chance
	},

	resists = { energy = -5, earth = 50, fire = 50, ice = 30 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 80 } },
		{ element = "physical", damage = { 0, 35 }, chance = 15, range = 7, radius = 1, effect = "explosion", missile = "small stone", aim = "target" },
		{ slows = { by = 0.6, lasts = 9 }, chance = 10, range = 7, radius = 4, effect = "poff" },
	},

	armor = 16, defense = 16, mitigation = 0.93,
	defenses = {
		{ hastens = { by = 0.31, lasts = 3 }, chance = 15, range = 7, effect = "red magic" },
	},
})
