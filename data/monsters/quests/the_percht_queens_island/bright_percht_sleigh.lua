monster("Bright Percht Sleigh", {
	health = 2300, experience = 500, speed = 0,
	outfit = { look = 1164 },
	race = "undead",

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ["life drain"] = 100, ["mana drain"] = 100, ice = 100, holy = 100, death = 100 },
	immune = { "paralysis", "outfit", "invisibility" },

	armor = 79, defense = 40,
})
