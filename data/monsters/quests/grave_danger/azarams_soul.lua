monster("Azaram's Soul", {
	description = "azaram's soul",
	health = 100000, born_with = 1, experience = 0, speed = 150,
	outfit = { look = 1219 },
	race = "undead",
	pushes_creatures = false,

	retarget = { every = 5, chance = 20 },
	prefers = {},
	steady = 95,
	events = { "soul_heal" },

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ["life drain"] = 100, ["mana drain"] = 100, drown = 100, ice = 100, holy = 100, death = 100 },
	immune = { "paralysis", "invisibility" },

	armor = 40, defense = 40,
})
