monster("Force Field", {
	health = 10000, experience = 0, speed = 0,
	outfit = { item = 2128 },
	race = "undead",

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },

	resists = { energy = 25, earth = 25, fire = 25, ice = 25, death = 90 },
	reflects = { physical = 20, energy = 20, earth = 20, fire = 20, ["life drain"] = 20, ["mana drain"] = 20, drown = 20, ice = 20, holy = 20, death = 20 },
	immune = { "paralysis", "outfit", "invisibility" },

	armor = 28, defense = 33,
})
