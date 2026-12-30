monster("Enraged Crystal Golem", {
	health = 700, experience = 550, speed = 120,
	outfit = { look = 508 },
	race = "venom",
	corpse = 16176,
	prey = false,

	bestiary = {
		number = 873, class = "construct", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Golem Workshop.",
	},

	steady = 70,

	says = { "Crrrrk! Chhhhr!" },

	loot = {
		{ "gold coin", count = 100 },
		{ "strong mana potion", chance = 8.27 },
		{ "crystalline spikes", chance = 7.98 },
		{ "strong health potion", chance = 7.14 },
		{ "crystalline arrow", chance = 5.1, count = 5 },
		{ "crystal sword", chance = 4.71 },
		{ "blue crystal splinter", chance = 4.12 },
		{ "cyan crystal fragment", chance = 1.05 },
		{ "glorious axe", chance = 0.36 },
	},

	resists = { physical = 20, fire = 100, ice = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 150 } },
	},

	armor = 38, defense = 15, mitigation = 1.65,
})
