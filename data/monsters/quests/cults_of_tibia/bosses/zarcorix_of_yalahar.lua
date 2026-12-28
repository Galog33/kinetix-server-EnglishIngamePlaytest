monster("Zarcorix Of Yalahar", {
	description = "Zarcorix Of Yalahar",
	health = 99999999, experience = 0, speed = 100,
	outfit = { look = 309 },
	events = { "YalahariHealth" },
	corpse = 18269,
	pushes_creatures = false,

	retarget = { every = 5, chance = 8 },
	avoids = { "fire", "energy", "poison" },

	reflects = { physical = 100, energy = 100, earth = 100, fire = 100, ["life drain"] = 100, ["mana drain"] = 100, drown = 100, ice = 100, holy = 100, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 400 } },
	},
})
