monster("Monk of the Order", {
	health = 240, experience = 200, speed = 120,
	outfit = { look = 57 },
	corpse = 18090,
	illusionable = true,

	prefers = { nearest = 70, weakest = 20, most_harmful = 10 },
	avoids = { "fire", "energy", "poison" },

	loot = {
		{ "bread", chance = 18.4 },
		{ "gold coin", chance = 14.5, count = 14 },
		{ "book of prayers", chance = 5.56 },
		{ "rope belt", chance = 3.14 },
		{ "ankh", chance = 2.42 },
		{ "brown flask", chance = 1.45 },
		{ 2815, chance = 1.21 }, -- scroll
		{ "safety pin", chance = 1.21 },
		{ 3289, chance = 0.966 }, -- staff
		{ "life crystal", chance = 0.725 },
		{ 2914, chance = 0.725 }, -- lamp
		{ "sandals", chance = 0.483 },
	},

	resists = { physical = -1, holy = 1, death = 1 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 130 } },
	},

	defense = 30,
	defenses = {
		{ heals = { 30, 50 }, chance = 15, effect = "blue magic" },
		{ hastens = { by = 0.3, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
