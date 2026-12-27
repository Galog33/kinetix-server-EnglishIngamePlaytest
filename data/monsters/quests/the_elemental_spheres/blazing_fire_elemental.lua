monster("Blazing Fire Elemental", {
	health = 650, experience = 450, speed = 110,
	outfit = { look = 49 },
	race = "fire",
	corpse = 8136,
	illusionable = true, pushes_creatures = false,

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 80, random = 20 },
	avoids = { "energy", "poison" },

	loot = {
		{ "gold coin", chance = 10, count = 40 },
		{ "flaming arrow", chance = 5, count = 4 },
		{ "glimmering soil", chance = 2.5 },
		{ "fiery heart", chance = 5.475 },
	},

	resists = { energy = 20, fire = 100, ice = -25, death = 30 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 100 } },
		{ element = "fire", damage = { 65, 205 }, every = 1, chance = 13, radius = 5, effect = "fire area" },
		{ element = "fire", damage = { 110, 150 }, every = 1, chance = 12, range = 7, radius = 5, effect = "fire area", missile = "fire", aim = "target" },
		{ leaves = "fire field", every = 1, chance = 15, range = 7, radius = 1, missile = "fire", aim = "target" },
	},

	armor = 20, defense = 20,
})
