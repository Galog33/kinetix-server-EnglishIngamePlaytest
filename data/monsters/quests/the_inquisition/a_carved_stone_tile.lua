monster("a carved stone tile", {
	description = "a carved stone tile",
	health = 100, experience = 0, speed = 0,
	outfit = { item = 516 },
	race = "undead",
	pushes_items = false, pushes_creatures = false, hides_health = true,

	retarget = { every = 5, chance = 16 },
	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },

	immune = { "invisibility" },

	armor = 10, defense = 5,

	summons = {
		most = 5,
		{ "Dreadbeast", chance = 25 },
	},
})
