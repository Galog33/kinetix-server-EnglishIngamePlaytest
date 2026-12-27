monster("Quara Predator Scout", {
	health = 890, experience = 400, speed = 85,
	outfit = { look = 20 },
	corpse = 6067,
	light = { level = 2, color = 35 },
	illusionable = true,

	bestiary = {
		number = 238, class = "aquatic", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Malada, Hrodmir Quara Scout Caves, Quara Grotto, Oramond.",
	},

	prefers = { nearest = 100 },
	avoids = { "energy", "poison" },

	says = { "Gnarrr!", "Tcharrr!", "Rrrah!", "Rraaar!" },

	loot = {
		{ "gold coin", chance = 50, count = 60 },
		{ "gold coin", chance = 48, count = 72 },
		{ "quara bone", chance = 10.15 },
		{ "scale armor", chance = 8.96 },
		{ "double axe", chance = 5.77 },
		{ "shrimp", chance = 5.05, count = 5 },
		{ "small diamond", chance = 5.02, count = 2 },
		{ "two handed sword", chance = 3.01 },
		{ "fish fin", chance = 1.08 },
		{ "northwind rod", chance = 0.96 },
	},

	resists = { energy = -10, earth = -10, fire = 100, ["life drain"] = 100, drown = 100, ice = 100 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 193 }, effect = "blood" },
	},

	armor = 30, defense = 30, mitigation = 1.04,
})
