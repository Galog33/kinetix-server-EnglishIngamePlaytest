monster("Gazer", {
	health = 120, experience = 90, speed = 70,
	outfit = { look = 109 },
	race = "venom",
	corpse = 6036,
	illusionable = true, pushes_creatures = false, prey = false,

	bestiary = {
		number = 109, class = "magical", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Hellgate bonelord cave, Vandura Bonelord Cave, also anywhere Elder Bonelords exist, as summons.",
	},

	prefers = { nearest = 100 },
	distance = 4,
	avoids = { "fire", "energy" },

	says = { "Mommy!?", "Buuuuhaaaahhaaaaa!", "Me need mana!" },

	loot = {
		{ "gold coin", chance = 99.35, count = 16 },
		{ "small flask of eyedrops", chance = 3.2 },
	},

	resists = { energy = 10, earth = 100, fire = -10, ice = 20 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 15 } },
		{ element = "life drain", damage = { 25, 35 }, chance = 15, range = 7, effect = "red magic" },
		{ element = "mana drain", damage = { 10, 35 }, chance = 10, range = 7 },
	},

	armor = 4, defense = 4, mitigation = 0.38,
})
