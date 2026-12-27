monster("Malicious Minion", {
	health = 4000, experience = 0, speed = 125,
	outfit = { look = 40 },
	race = "undead",
	corpse = 5985,

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },

	resists = { energy = 15, earth = 15, fire = 15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 200 } },
		{ element = "physical", damage = { 0, 180 }, every = 1, chance = 15, range = 7, effect = "poff", missile = "snowball" },
		{ element = "energy", damage = { 0, 175 }, every = 1, chance = 12, length = 3, effect = "poff" },
	},

	armor = 28, defense = 33,
})
