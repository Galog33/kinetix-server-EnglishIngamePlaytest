monster("Iks Churrascan", {
	health = 1520, experience = 0, speed = 105,
	outfit = { look = 1587 },
	corpse = 42061,
	prey = false,

	bestiary = {
		number = 2350, class = "undead", kills = { 50, 500, 1000 }, points = 25, stars = 3, occurrence = "rare",
		places = "Iksupan",
	},

	prefers = { nearest = 100 },

	says = { "Gnahrgh!" },

	loot = {
		{ "gold coin", count = 249 },
		{ "brown crystal splinter", chance = 7.08 },
		{ "small enchanted sapphire", chance = 6.99 },
		{ "green crystal splinter", chance = 6.22 },
		{ "small emerald", chance = 4.23 },
		{ "onyx chip", chance = 3.89 },
		{ "small ruby", chance = 3.54 },
		{ "opal", chance = 3.37 },
		{ "stone skin amulet", chance = 2.61 },
	},

	resists = { physical = 5, energy = -5, fire = 5, ice = -5, death = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 250 }, effect = "purple energy" },
		{ element = "physical", damage = { 75, 100 }, chance = 40, length = 7, effect = "slash" },
		{ element = "physical", damage = { 100, 160 }, chance = 15, range = 1, effect = "explosion hit" },
	},

	armor = 36, defense = 25, mitigation = 2.09,
})
