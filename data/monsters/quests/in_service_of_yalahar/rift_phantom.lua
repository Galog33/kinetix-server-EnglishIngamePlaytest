monster("Rift Phantom", {
	health = 150, experience = 0, speed = 80,
	outfit = { look = 48 },
	race = "undead",
	corpse = 5993,
	illusionable = true, hostile = false, pushes_creatures = false,

	retarget = false,
	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },

	armor = 10, defense = 5, mitigation = 0.51,
})
