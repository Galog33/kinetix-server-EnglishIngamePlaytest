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
		{ "crystal sword", chance = 4.71 },
		{ "glorious axe", chance = 0.36 },
		{ "strong health potion", chance = 7.14 },
		{ "strong mana potion", chance = 8.27 },
		{ "blue crystal splinter", chance = 4.12 },
		{ "cyan crystal fragment", chance = 1.05 },
		{ "crystalline spikes", chance = 7.98 },
	},

	resists = { physical = 20, fire = 100, ice = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 150 } },
	},

	armor = 15, defense = 15,
})
