monster("Yalahari", {
	description = "a Yalahari",
	health = 150, experience = 5, speed = 100,
	outfit = { look = 309 },
	corpse = 18269,
	hostile = false, pushes_creatures = false,

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },

	says = {
		"Welcome to Yalahar, outsider.",
		"Hail Yalahar.",
		"You can learn a lot from us.",
		"Our wisdom and knowledge are unequalled in this world.",
		"That knowledge would overburden your fragile mind.",
		"I wouldn't expect you to understand.",
		"One day Yalahar will return to its former glory.",
	},

	resists = { physical = 100, earth = 100, death = 100 },
	immune = { "paralysis", "invisibility" },

	mitigation = 0.08,
})
