monster("Dragon Lord Hatchling", {
	health = 750, experience = 645, speed = 84,
	outfit = { look = 272 },
	corpse = 270,
	illusionable = true,

	bestiary = {
		number = 386, class = "dragon", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Thais Dragon Lair, Venore Dragon Lair, Edron Dragon Lair by the Fire Axe Quest, on the way to Pythius the Rotten, Razzachai, Dragonblaze Peaks.",
	},

	flees_below = 30,

	says = { "Fchu?", "Rooawwrr" },

	loot = {
		{ "dragon ham", chance = 77.91 },
		{ "gold coin", chance = 72.69, count = 170 },
		{ "green mushroom", chance = 0.49 },
		{ "mana potion", chance = 0.441 },
		{ "magma boots", chance = 0.1 },
	},

	resists = { energy = -5, earth = 75, fire = 100, ice = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 90 } },
		{ element = "fire", damage = { 90, 125 }, chance = 10, length = 5, spread = 2, effect = "fire area" },
		{ element = "fire", damage = { 55, 105 }, chance = 15, range = 7, radius = 4, effect = "fire area", missile = "fire", aim = "target" },
		{ leaves = "fire field", chance = 10, range = 7, radius = 3, missile = "fire", aim = "target" },
	},

	armor = 29, defense = 20, mitigation = 1.61,
	defenses = {
		{ heals = { 26, 48 }, chance = 15, effect = "blue magic" },
	},
})
