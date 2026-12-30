monster("Lost Thrower", {
	health = 1700, experience = 1500, speed = 120,
	outfit = { look = 539 },
	corpse = 17718,

	bestiary = {
		number = 926, class = "humanoid", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Caves of the Lost, Lower Spike and in the Lost Dwarf version of the Forsaken Mine.",
	},

	distance = 4,
	avoids = { "energy" },

	says = { "<grunt>", "Yagga! Yagga!", "Hurrr!" },

	loot = {
		{ "platinum coin", chance = 70 },
		{ "gold coin", chance = 50, count = 100 },
		{ "gold coin", chance = 50, count = 37 },
		{ "broken throwing axe", chance = 15.1 },
		{ "lost bracers", chance = 14.86 },
		{ "great health potion", chance = 14.73 },
		{ "brown mushroom", chance = 14.5, count = 2 },
		{ "great mana potion", chance = 13.47 },
		{ "red hair dye", chance = 12.3 },
		{ 12600, chance = 12.18 }, -- coal
		{ "mad froth", chance = 11.81 },
		{ "bloody dwarven beard", chance = 11.8 },
		{ "iron ore", chance = 9.47 },
		{ "basalt figurine", chance = 7.9 },
		{ "basalt fetish", chance = 6.15 },
		{ "helmet of the lost", chance = 1.59 },
		{ "buckle", chance = 0.85 },
	},

	resists = { physical = 10, energy = 10, earth = 100, fire = 15, ice = -5, death = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 301 } },
		{ element = "physical", damage = { 0, 250 }, chance = 20, range = 7, radius = 1, effect = "explosion", missile = "throwing star", aim = "target" },
		{ element = "physical", damage = 0, chance = 5, range = 7, radius = 2, effect = "red magic" },
		{ element = "physical", damage = { 150, 300 }, chance = 10, range = 7, radius = 2, effect = "stun", missile = "whirling club", aim = "target" },
		{ drunk = 6, chance = 10, radius = 3, effect = "explosion", missile = "whirling axe", aim = "target" },
	},

	armor = 55, defense = 30, mitigation = 2.22,
	defenses = {
		{ heals = { 100, 500 }, chance = 5, effect = "blue magic" },
		{ invisible = 10, chance = 10, effect = "teleport" },
	},
})
