monster("Iks Aucar", {
	health = 1520, experience = 1240, speed = 105,
	outfit = { look = 1587 },
	corpse = 42053,

	bestiary = {
		number = 2344, class = "undead", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Iksupan",
	},

	prefers = { nearest = 100 },

	says = { "Chaahrrr!", "Hrmmmh!", "Cathach!!", "Chaahrrr!" },

	loot = {
		{ "gold coin", count = 75 },
		{ "platinum coin", count = 4, chance = 43 },
		{ "brown crystal splinter", chance = 15.5 },
		{ "green crystal splinter", chance = 15.06 },
		{ "small enchanted sapphire", chance = 10.1 },
		{ "plate shield", chance = 8.72 },
		{ "onyx chip", chance = 8.06, count = 2 },
		{ "opal", chance = 7.26 },
		{ "small emerald", chance = 6.82 },
		{ "war hammer", chance = 5.62 },
		{ "strong health potion", chance = 5.18, count = 2 },
		{ "small ruby", chance = 4.3, count = 2 },
		{ "rotten feather", chance = 2.17 },
		{ "ritual tooth", chance = 1.33 },
		{ "gold-brocaded cloth", chance = 0.89 },
		{ "stone skin amulet", chance = 0.465 },
		{ "broken iks sandals", chance = 0.04 },
		{ "broken iks faulds", chance = 0.0293 },
		{ "broken iks cuirass", chance = 0.0207 },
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
