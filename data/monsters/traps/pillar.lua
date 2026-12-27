monster("Pillar", {
	health = 100, experience = 0, speed = 0,
	outfit = { item = 2190 },
	race = "undead",
	hides_health = true,

	retarget = false,
	prefers = { nearest = 100 },
	steady = 95,

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ["life drain"] = 100, drown = 100, ice = 100, holy = 100, death = 100 },
	immune = { "paralysis", "invisibility" },

	armor = 1, defense = 1,
})
