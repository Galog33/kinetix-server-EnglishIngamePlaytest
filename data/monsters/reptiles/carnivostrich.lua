monster("Carnivostrich", {
	health = 8250, experience = 7290, speed = 168,
	outfit = { look = 1605 },
	corpse = 42226,
	illusionable = true,

	bestiary = {
		number = 2341, class = "bird", kills = { 100, 1000, 2500 }, points = 50, stars = 4, occurrence = "uncommon",
		places = "Ingol",
	},

	prefers = { nearest = 100 },
	distance = 3,

	says = { "Yooohhouuu!", "GRROARR", "Grrrrrrrr!", "Yoooohhuuuu!!" },

	loot = {
		{ "platinum coin", chance = 80.45, count = 28 },
		{ "small ruby", chance = 16.39, count = 8 },
		{ "small emerald", chance = 8.33, count = 8 },
		{ "strong mana potion", chance = 4.91, count = 4 },
		{ "carnivostrich feather", chance = 3.47, count = 4 },
		{ "underworld rod", chance = 2.42 },
		{ "wand of voodoo", chance = 2.11 },
		{ "blue gem", chance = 2.09 },
		{ "spellbook of mind control", chance = 0.81 },
		{ "boots of haste", chance = 0.62 },
	},

	resists = { physical = -10, energy = 15, fire = -10, ice = -10, holy = -20, death = 5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 500 }, over_time = { condition = "poison", total = 480, every = 4 } },
		{ element = "physical", damage = { 386, 480 }, every = 2.5, chance = 40, range = 7, missile = "large rock" },
		{ element = "physical", damage = { 100, 135 }, every = 3, chance = 40, range = 7, missile = "small stone" },
		{ element = "death", damage = { 350, 495 }, every = 3.5, chance = 30, length = 7, effect = "black smoke" },
		{ element = "energy", damage = { 280, 320 }, every = 4, chance = 30, length = 7, effect = "energy hit" },
		{ "energy chain", damage = { 302, 309 }, every = 4.5, chance = 20, range = 3 },
		{ "thunderstorm ring", damage = { 325, 415 }, every = 5, chance = 20 },
	},

	armor = 63, defense = 50,
})
