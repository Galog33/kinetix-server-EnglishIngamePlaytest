monster("Dwarf Geomancer", {
	health = 380, experience = 265, speed = 100,
	outfit = { look = 66 },
	corpse = 6015,
	illusionable = true,

	bestiary = {
		number = 66, class = "humanoid", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Mount Sternum Undead Cave, Dwarf Mines, Circle Room in Kazordoon, Triangle Tower, Tiquanda Dwarf Cave, Cormaya Dwarven Cave, Beregar Mines.",
	},

	prefers = { nearest = 100 },
	distance = 4, flees_below = 110, steady = 70,
	avoids = { "energy", "poison" },

	says = { "Hail Durin!", "Earth is the strongest element.", "Dust to dust." },

	loot = {
		{ "small sapphire", chance = 0.71 },
		{ "gold coin", chance = 50, count = 35 },
		{ 3046, chance = 14 }, -- magic light wand
		{ 3059, chance = 0.36 }, -- spellbook
		{ 3097, chance = 0.53 }, -- dwarven ring
		{ "blank rune", chance = 33 },
		{ "clerical mace", chance = 1.12 },
		{ "pear", chance = 25 },
		{ "white mushroom", chance = 60, count = 2 },
		{ "iron ore", chance = 0.12 },
		{ "terra boots", chance = 0.47 },
		{ "geomancer's robe", chance = 8 },
		{ "geomancer's staff", chance = 7 },
	},

	resists = { energy = 10, earth = 20, fire = 60, ice = -5, holy = 10, death = -10 },
	immune = { "invisibility" },

	attacks = {
		{ element = "earth", damage = { 50, 110 }, chance = 20, range = 7, effect = "green rings", missile = "small earth" },
		{ element = "mana drain", damage = { 50, 80 }, chance = 10, range = 7 },
	},

	armor = 15, defense = 15, mitigation = 0.91,
	defenses = {
		{ heals = { 75, 125 }, chance = 40, effect = "blue magic" },
	},
})
