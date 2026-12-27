monster("Deathspawn", {
	health = 225, experience = 0, speed = 51,
	outfit = { look = 226, head = 114, body = 98, legs = 97, feet = 114 },
	corpse = 3105,
	pushes_creatures = false,

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },
	avoids = { "fire" },

	resists = { energy = 15, earth = 100, fire = 15, ice = 15, holy = -10, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 40 }, over_time = { condition = "poison", total = 30, every = 4 }, effect = "blood" },
		{ element = "death", damage = { 400, 700 }, every = 1, chance = 10, range = 7, effect = "teleport" },
		{ element = "energy", damage = { 200, 450 }, every = 1, chance = 10, range = 7, effect = "explosion" },
	},

	armor = 1, defense = 5,
})
