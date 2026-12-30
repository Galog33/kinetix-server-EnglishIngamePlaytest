-- The bestiary of the client knows no yellow one.
monster("Yellow Butterfly", {
	name = "Butterfly",
	health = 2, experience = 0, speed = 160,
	outfit = { look = 10 },
	race = "venom",
	corpse = 5013,
	pushable = true, hostile = false, pushes_items = false, pushes_creatures = false, prey = false,

	retarget = { every = 5, chance = 20 },
	prefers = { nearest = 60, random = 40 },
	distance = 6, flees_below = 2,
	avoids = { "fire", "energy", "poison" },

	armor = 10, defense = 5,
})
