monster("Massive Energy Elemental", {
	health = 1100, experience = 950, speed = 215,
	outfit = { look = 290 },
	race = "venom",
	corpse = 8138,
	light = { level = 4, color = 203 },
	pushes_creatures = false, prey = false,

	bestiary = {
		number = 456, class = "elemental", kills = { 50, 500, 1000 }, points = 25, stars = 3, occurrence = "uncommon",
		places = "North west of Ankrahmun, you must Levitate to hunt. Two can also be found in the Asura Palace.",
	},

	retarget = { every = 4, chance = 15 },
	flees_below = 1, steady = 85,
	avoids = { "poison" },

	loot = {
		{ "gold coin", chance = 50, count = 100 },
		{ "gold coin", chance = 50, count = 91 },
		{ "strong mana potion", chance = 17.45 },
		{ "flash arrow", chance = 8.84, count = 15 },
		{ 8895, chance = 7.34 }, -- rusted armor
		{ "great mana potion", chance = 5.45 },
		{ "small amethyst", chance = 3.27, count = 3 },
		{ "lightning pendant", chance = 0.73 },
		{ "wand of starstorm", chance = 0.73 },
		{ "shockwave amulet", chance = 0.5 },
		{ "might ring", chance = 0.408 },
		{ "spellbook of warding", chance = 0.36 },
		{ "lightning legs", chance = 0.15 },
	},

	resists = { physical = 50, energy = 100, earth = -5, fire = 100, ice = 100, holy = 20, death = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 175 } },
		{ element = "energy", damage = { 270, 615 }, chance = 10, range = 7, radius = 2, effect = "energy hit", missile = "energy", aim = "target" },
		{ element = "energy", damage = { 175, 205 }, chance = 15, range = 7, effect = "energy hit", missile = "energy ball" },
		{ "massive energy elemental electrify", chance = 20 },
	},

	armor = 35, defense = 20, mitigation = 1.65,
	defenses = {
		{ heals = { 190, 250 }, chance = 5, effect = "blue magic" },
	},
})
