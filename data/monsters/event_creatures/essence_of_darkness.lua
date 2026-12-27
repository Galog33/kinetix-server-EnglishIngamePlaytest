monster("Essence of Darkness", {
	health = 1000, experience = 30, speed = 115,
	outfit = { look = 315 },
	race = "undead",
	corpse = 11317,
	pushes_creatures = false,

	retarget = false,
	steady = 85,
	avoids = { "fire" },

	resists = { physical = 100, energy = 100, earth = 100, fire = 98, ["life drain"] = 100, ice = 100, holy = 80, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 100 } },
	},

	armor = 10, defense = 10, mitigation = 0.25,
})
