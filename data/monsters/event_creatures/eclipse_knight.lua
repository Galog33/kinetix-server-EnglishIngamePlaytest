monster("Eclipse Knight", {
	health = 45000, experience = 4650, speed = 120,
	outfit = { look = 234 },
	race = "undead",
	corpse = 6327,

	prefers = { nearest = 100 },
	steady = 80,

	says = { "Yes, flee from me!", "You can run but you can not hide!" },

	loot = {
		{ "midnight shard", chance = 25 },
	},

	resists = { fire = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 5000 } },
		{ element = "physical", damage = { 0, 781 }, chance = 10, range = 7, missile = "throwing knife" },
		{ "dark torturer skill reducer", chance = 5 },
	},

	armor = 40, defense = 40,
	defenses = {
		{ heals = { 200, 250 }, chance = 10, effect = "blue magic" },
	},
})
