monster("The Blazing Rose", {
	description = "The Blazing Rose",
	health = 10000, experience = 10000, speed = 175,
	outfit = { look = 1068, head = 114, body = 113, legs = 76, feet = 79, addons = 3 },
	race = "undead",
	corpse = 28794,
	reward_boss = true,

	boss = { number = 1600, rank = "archfoe" },

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },
	events = { "AsurasMechanic" },

	resists = { energy = 20, earth = 20, fire = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 200 } },
		{ element = "physical", damage = { 0, 180 }, every = 1, chance = 15, range = 7, effect = "poff", missile = "snowball" },
		{ element = "energy", damage = { 0, 175 }, every = 1, chance = 12, length = 3, effect = "poff" },
	},

	armor = 28, defense = 33,
})
