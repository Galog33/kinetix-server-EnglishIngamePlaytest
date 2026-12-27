monster("Broodrider Inferniarch", {
	health = 9600, experience = 7400, speed = 165,
	outfit = { look = 1796 },
	race = "fire",
	corpse = 50006,
	prey = false,

	bestiary = {
		number = 2603, class = "demon", kills = { 50, 500, 2500 }, points = 50, stars = 4, occurrence = "uncommon",
		places = "Azzilon Castle.",
	},

	steady = 80,

	shouts = { "Mah...Hun Hur...!" },

	loot = {
		{ "platinum coin", chance = 5, count = 25 },
		{ "drill bolt", chance = 0.9, count = 5 },
		{ "broodrider saddle", chance = 1 },
		{ "mummified demon finger", chance = 0.155 },
		{ "blue crystal splinter", chance = 0.3 },
		{ "onyx chip", chance = 1.5, count = 3 },
		{ "magma legs", chance = 0.8 },
		{ "arbalest", chance = 0.3 },
		{ "power bolt", chance = 1, count = 5 },
		{ "demonic core essence", chance = 0.1 },
		{ "demonic matter", chance = 4.761 },
	},

	resists = { ice = -15, holy = -10, energy = -5, earth = 10, death = 15, fire = 20, ["life drain"] = 100, ["mana drain"] = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 167, 374 } },
		{ element = "physical", damage = { 402, 426 }, every = 3, chance = 20, range = 1, effect = "bite" },
		{ element = "death", damage = { 219, 261 }, chance = 15, range = 4, effect = "death area", missile = "bolt" },
		{ element = "death", damage = { 400, 472 }, chance = 20, range = 4, effect = "death area" },
	},

	armor = 70, defense = 15, mitigation = 2.05,
})
