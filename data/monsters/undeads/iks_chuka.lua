monster("Iks Chuka", {
	health = 1240, experience = 1310, speed = 120,
	outfit = { look = 1588 },
	corpse = 42057,

	bestiary = {
		number = 2345, class = "undead", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Iksupan",
	},

	prefers = { nearest = 100 },
	distance = 3,

	says = { "Pucataaan!", "Mahrrrca!", "Puccahtaaan!" },

	loot = {
		{ "gold coin", count = 82 },
		{ "platinum coin", chance = 40.4, count = 4 },
		{ "violet crystal shard", chance = 15.87 },
		{ "green crystal splinter", chance = 12.35 },
		{ "small sapphire", chance = 9.94, count = 2 },
		{ "royal spear", chance = 3.96 },
		{ 3007, chance = 1.76 }, -- crystal ring
		{ "rotten feather", chance = 1.71 },
		{ "gold ingot", chance = 1.46 },
		{ "ritual tooth", chance = 1.34 },
		{ "gold-brocaded cloth", chance = 0.96 },
		{ "stone skin amulet", chance = 0.511 },
		{ "broken iks spear", chance = 0.11 },
		{ "broken iks headpiece", chance = 0.05 },
		{ "broken iks sandals", chance = 0.0284 },
	},

	resists = { energy = -5, fire = 5, holy = -10, death = 15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 175 } },
		{ element = "physical", damage = { 100, 130 }, chance = 40, range = 4, missile = "enchanted spear" },
		{ element = "physical", damage = { 110, 175 }, chance = 30, radius = 2, effect = "explosion hit" },
		{ element = "death", damage = { 98, 114 }, chance = 15, range = 5, radius = 1, effect = "death area", missile = "death", aim = "target" },
	},

	armor = 29, defense = 30, mitigation = 1.56,
})
