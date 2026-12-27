monster("Bone Jaw", {
	health = 10000, experience = 0, speed = 175,
	outfit = { look = 384 },
	race = "undead",
	corpse = 12336,

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },

	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 200 } },
		{ element = "physical", damage = { 0, 180 }, every = 1, chance = 15, range = 7, effect = "poff", missile = "snowball" },
		{ element = "energy", damage = { 0, 175 }, every = 1, chance = 12, length = 3, effect = "poff" },
	},

	armor = 28, defense = 33,
})
