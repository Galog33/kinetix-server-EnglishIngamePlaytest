monster("Ashes of Burning Hatred", {
	description = "a ashes of burning hatred",
	health = 15000, experience = 0, speed = 0,
	outfit = { item = 34009 },
	race = "undead",
	corpse = 5993,
	mana = 100,

	retarget = { every = 2, chance = 40 },
	prefers = { random = 100 },
	events = { "BurningChangeForm" },

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ["life drain"] = 100, ["mana drain"] = 100, drown = 100, ice = 100, holy = 100, death = 100 },
	immune = { "paralysis" },

	attacks = {
		{ element = "fire", damage = { 555, 703 }, chance = 25, range = 9, missile = "fire" },
	},

	armor = 10, defense = 5,
})
