monster("Merlkin", {
	health = 235, experience = 145, speed = 97,
	outfit = { look = 117 },
	corpse = 6044,
	illusionable = true, pushes_creatures = false,

	bestiary = {
		number = 117, class = "mammal", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Banuta, north-east of Port Hope.",
	},

	prefers = { nearest = 100 },
	distance = 4, steady = 70,
	avoids = { "fire", "energy", "poison" },

	says = { "Ugh! Ugh! Ugh!", "Holy banana!", "Chakka! Chakka!" },

	loot = {
		{ "gold coin", chance = 69.5, count = 45 },
		{ "small amethyst", chance = 0.26 },
		{ 3046, chance = 3 }, -- magic light wand
		{ "wand of decay", chance = 1.05 },
		{ "orange", chance = 1, count = 5 },
		{ "banana", chance = 30.35, count = 12 },
		{ "banana staff", chance = 0.1 },
		{ "ape fur", chance = 1 },
		{ "mana potion", chance = 0.66 },
		{ "banana sash", chance = 1.8 },
	},

	resists = { energy = 10, fire = 20, ice = -15, holy = 10, death = -5 },
	immune = { "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 30 } },
		{ element = "fire", damage = { 60, 90 }, chance = 15, range = 7, effect = "burning", missile = "fire" },
		{ element = "energy", damage = { 15, 45 }, chance = 20, range = 7, effect = "energy hit", missile = "energy" },
		{ leaves = "poison field", chance = 15, range = 7, radius = 1, missile = "poison", aim = "target" },
	},

	armor = 16, defense = 15, mitigation = 1.04,
	defenses = {
		{ heals = { 30, 40 }, chance = 25, effect = "blue magic" },
	},
})
