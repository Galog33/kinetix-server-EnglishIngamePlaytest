monster("The Lily of Night", {
	description = "The Lily of Night",
	health = 19000, experience = 10000, speed = 175,
	outfit = { look = 1068, body = 57, legs = 90, feet = 79, addons = 2 },
	race = "undead",
	corpse = 28802,
	reward_boss = true,

	boss = { number = 1602, rank = "archfoe" },

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },
	events = { "AsurasMechanic" },

	resists = { death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 200 } },
		{ element = "physical", damage = { 0, 180 }, every = 1, chance = 15, range = 7, effect = "poff", missile = "snowball" },
		{ element = "energy", damage = { 0, 175 }, every = 1, chance = 12, length = 3, effect = "poff" },
	},

	armor = 28, defense = 33,
})
