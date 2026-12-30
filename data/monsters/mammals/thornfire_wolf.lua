monster("Thornfire Wolf", {
	health = 600, experience = 200, speed = 160,
	outfit = { look = 414 },
	race = "venom",
	corpse = 12717,
	light = { level = 5, color = 206 },
	illusionable = true, pushes_items = false, prey = false,

	bestiary = {
		number = 739, class = "magical", kills = { 2, 3, 5 }, points = 50, stars = 3, occurrence = "very rare",
		places = "Shadowthorn.",
	},

	prefers = { nearest = 100 },

	says = { "Hfffff!", "Rrrrrr!", "Graaawwwr!" },

	loot = {
		{ "gold coin", chance = 64, count = 53 },
		{ "meat", chance = 34 },
		{ "flaming arrow", chance = 15, count = 8 },
		{ "wolf paw", chance = 7.9 },
		{ "fiery heart", chance = 7.9 },
		{ "small diamond", chance = 6.9 }, -- ASSUMED(15.40): the chance
		{ "fire sword", chance = 2.2 }, -- ASSUMED(15.40): the chance
		{ "wand of inferno", chance = 2.2 }, -- ASSUMED(15.40): the chance
	},

	resists = { energy = 10, earth = 5, fire = 100, ice = -5 },
	immune = { "paralysis" },

	attacks = {
		{ "melee", damage = { 0, 68 } },
		{ element = "physical", damage = { 35, 70 }, chance = 15, range = 1, missile = "whirling sword" },
		{ element = "fire", damage = { 30, 70 }, chance = 15, range = 7, radius = 2, effect = "explosion hit", missile = "fire", aim = "target" },
		{ leaves = "fire field", chance = 10, range = 7, radius = 2, aim = "target" },
	},

	armor = 18, defense = 15, mitigation = 1.01,
	defenses = {
		{ heals = { 100, 220 }, every = 1, chance = 20, effect = "blue magic" },
	},
})
