monster("Haunted Treeling", {
	health = 450, experience = 310, speed = 115,
	outfit = { look = 310 },
	race = "undead",
	corpse = 8953,

	bestiary = {
		number = 511, class = "plant", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Vengoth surface, Vengoth Castle (Boreth's tower), Northern Zao Plantations, Tiquanda Laboratory, Dryad Gardens.",
	},

	steady = 85,
	avoids = { "fire", "energy" },

	says = { "Knarrrz", "Huuhuuhuuuhuuaarrr", "Knorrrrrr" },

	loot = {
		{ "gold coin", chance = 91.92, count = 95 },
		{ 3139, chance = 29.19 }, -- wooden trash
		{ "red mushroom", chance = 7.7, count = 2 },
		{ "health potion", chance = 5.13 },
		{ "white mushroom", chance = 5.03, count = 2 },
		{ "haunted piece of wood", chance = 4.95 },
		{ "orange mushroom", chance = 1.8 },
		{ "strong health potion", chance = 1.04 },
		{ 3097, chance = 0.66 }, -- dwarven ring
		{ "small emerald", chance = 0.62 },
		{ "bullseye potion", chance = 0.1 },
	},

	resists = { earth = 100, fire = -5, ice = 10, holy = 20, death = 10 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 150 } },
		{ element = "mana drain", damage = { 30, 100 }, chance = 5, radius = 4, effect = "green rings" },
		{ slows = { by = 0.7, lasts = 15 }, chance = 15, length = 5, effect = "small plants" },
		{ element = "physical", damage = { 0, 100 }, chance = 15, range = 7, radius = 1, effect = "biting plant", missile = "small earth", aim = "target" },
		{ element = "earth", damage = { 55, 100 }, chance = 10, radius = 4, effect = "poison hit", aim = "target" },
		{ element = "earth", damage = 0, chance = 10, radius = 1, effect = "poison area" },
	},

	armor = 20, mitigation = 1.44,
})
