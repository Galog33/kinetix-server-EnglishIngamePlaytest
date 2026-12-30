-- ASSUMED(15.40): everything but the outfit, the voices and the pieces of wood
monster("Bane Lord", {
	health = 5000, experience = 1200, speed = 120,
	outfit = { look = 310 },
	race = "venom",
	corpse = 8953,
	pushes_items = false, prey = false,

	boss = { number = 768, rank = "nemesis" },

	prefers = { nearest = 100 },
	avoids = { "energy", "poison" },

	says = { "You shall not succeed!", "This time we will prevail!" },

	loot = {
		{ "sugar oat" },
		{ "dry piece of wood", count = 3 },
		{ 3135, chance = 15.22, count = 96 },
		{ "bamboo leaves", chance = 8.51 },
		{ "bag of apple slices", chance = 6.38 },
		{ "slug drug", chance = 4.26 },
		{ "golden fir cone", chance = 2.13 },
	},

	resists = { physical = -10, energy = 90, earth = 90, fire = 90, ice = 90, holy = 90, death = 90 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 300 } },
		{ element = "earth", damage = { 0, 200 }, chance = 15, range = 7, missile = "earth" },
	},

	armor = 30, defense = 30,
})
