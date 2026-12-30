monster("Memory of an Elf", {
	health = 3440, experience = 1440, speed = 110,
	outfit = { look = 63 },
	corpse = 6011,
	pushes_creatures = false,

	prefers = { nearest = 100 },
	distance = 4,

	loot = {
		{ "gold coin", chance = 37, count = 70 },
		{ 2815, chance = 32.4 }, -- scroll
		{ "melon", chance = 19.4 },
		{ "blank rune", chance = 18 },
		{ "bread", chance = 14 },
		{ "sling herb", chance = 10.8 },
		{ 3447, chance = 8.63 }, -- arrow
		{ "health potion", chance = 7.91 },
		{ "green tunic", chance = 7 },
		{ "sandals", chance = 5.04 },
		{ "grave flower", chance = 3.6 },
		{ "strong mana potion", chance = 3 },
		{ "elven amulet", chance = 2.16 },
		{ "candlestick", chance = 2.1 },
		{ "life crystal", chance = 1.44 },
		{ "wand of cosmic energy", chance = 1.16 },
		{ 3509, chance = 1 }, -- inkwell
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 35 } },
		{ element = "physical", damage = { 0, 70 }, chance = 10, range = 7, missile = "arrow" },
		{ element = "energy", damage = { 30, 50 }, chance = 10, range = 7, effect = "energy hit", missile = "energy" },
		{ element = "death", damage = { 70, 85 }, chance = 10, range = 7, effect = "death area", missile = "sudden death" },
	},

	armor = 15, defense = 15, mitigation = 1.91,
	defenses = {
		{ heals = { 40, 60 }, chance = 15, effect = "blue magic" },
	},
})
