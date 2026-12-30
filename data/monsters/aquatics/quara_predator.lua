monster("Quara Predator", {
	health = 2200, experience = 1850, speed = 225,
	outfit = { look = 20 },
	corpse = 6067,
	light = { level = 2, color = 35 },
	illusionable = true,

	bestiary = {
		number = 237, class = "aquatic", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Calassa, Frozen Trench, Sunken Quarter, Alchemist Quarter (unreachable), The Inquisition Quest, Seacrest Grounds.",
	},

	prefers = { nearest = 100 },
	avoids = { "energy", "poison" },

	says = { "Gnarrr!", "Tcharrr!", "Rrrah!", "Rraaar!" },

	loot = {
		{ "gold coin", chance = 28, count = 100 },
		{ "gold coin", chance = 50, count = 54 },
		{ "quara bone", chance = 9.86 },
		{ "royal spear", chance = 9.24, count = 7 },
		{ "small diamond", chance = 5.3, count = 2 },
		{ "shrimp", chance = 4.98, count = 5 },
		{ "double axe", chance = 3.011 },
		{ "fish fin", chance = 1.92 },
		{ "great health potion", chance = 1.04 },
		{ "relic sword", chance = 0.67 },
		{ "assassin star", chance = 0.53 },
		{ "glacier robe", chance = 0.44 },
		{ "skull helmet", chance = 0.39 },
		{ "giant shrimp", chance = 0.01 },
	},

	resists = { energy = -25, earth = -10, fire = 100, ["life drain"] = 100, drown = 100, ice = 100 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 473 }, effect = "blood" },
	},

	armor = 40, defense = 45, mitigation = 2.31,
	defenses = {
		{ hastens = { by = 0.27, lasts = 5 }, chance = 15, effect = "green magic" },
		{ heals = { 25, 75 }, chance = 10, effect = "blue magic" },
	},
})
