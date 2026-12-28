monster("The Spellstealer (Creator)", {
	name = "The Spellstealer",
	description = "The Spellstealer",
	health = 100000, experience = 0, speed = 175,
	outfit = { look = 12, head = 101, body = 101, legs = 101, feet = 101 },
	race = "undead",
	corpse = 6068,
	reward_boss = true,

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 500 } },
		{ element = "physical", damage = { 0, 180 }, every = 1, chance = 15, range = 7, effect = "poff", missile = "snowball" },
		{ element = "energy", damage = { 0, 175 }, every = 1, chance = 12, length = 3, effect = "poff" },
	},

	armor = 28, defense = 33,
})
