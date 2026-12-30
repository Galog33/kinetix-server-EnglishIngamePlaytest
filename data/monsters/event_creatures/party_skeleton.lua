monster("Party Skeleton", {
	health = 40, experience = 0, speed = 77,
	outfit = { look = 33 },
	race = "undead",
	corpse = 5972,
	illusionable = true, pushable = true, hostile = false, pushes_items = false, pushes_creatures = false,

	retarget = false,
	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },

	resists = { death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 20 } },
		{ element = "life drain", damage = { 7, 13 }, every = 1, chance = 9, range = 1 },
	},

	armor = 2, defense = 9, mitigation = 0.11,
})
