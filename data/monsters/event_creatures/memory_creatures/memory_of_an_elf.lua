monster("Memory of an Elf", {
	health = 3440, experience = 1440, speed = 110,
	outfit = { look = 63 },
	corpse = 6011,
	pushes_creatures = false,

	prefers = { nearest = 100 },
	distance = 4,

	loot = {
		{ "gold coin", chance = 37, count = 70 },
		{ "candlestick", chance = 2.1 },
		{ "bread", chance = 14 },
		{ 3509, chance = 1 }, -- inkwell
		{ "green tunic", chance = 7 },
		{ "blank rune", chance = 18 },
		{ "wand of cosmic energy", chance = 1.16 },
		{ "strong mana potion", chance = 3 },
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 35 } },
		{ element = "physical", damage = { 0, 70 }, chance = 10, range = 7, missile = "arrow" },
		{ element = "energy", damage = { 30, 50 }, chance = 10, range = 7, effect = "energy hit", missile = "energy" },
		{ element = "death", damage = { 70, 85 }, chance = 10, range = 7, effect = "death area", missile = "sudden death" },
	},

	armor = 15, defense = 15, mitigation = 1.2,
	defenses = {
		{ heals = { 40, 60 }, chance = 15, effect = "blue magic" },
	},
})
