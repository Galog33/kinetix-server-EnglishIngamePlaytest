monster("Bone Capsule", {
	health = 70000, experience = 0, speed = 0,
	outfit = { look = 863 },
	race = "undead",
	pushes_creatures = false,

	retarget = false,
	events = { "BoneCapsule" },

	resists = { physical = -10, energy = -10, earth = 90, ice = -10, death = 20 },
	immune = { "paralysis", "outfit", "invisibility" },

	armor = 60, defense = 55,
})
