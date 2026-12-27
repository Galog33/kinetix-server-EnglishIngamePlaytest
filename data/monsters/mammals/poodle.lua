monster("Poodle", {
	health = 20, experience = 0, speed = 100,
	outfit = { look = 473 },
	corpse = 5971,
	mana = 220, summonable = true, illusionable = true, pushable = true, hostile = false, pushes_items = false, pushes_creatures = false,

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 8,
	avoids = { "fire", "energy", "poison" },

	says = { "Wuff wuff" },

	armor = 1, defense = 2,
})
