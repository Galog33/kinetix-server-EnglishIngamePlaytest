monster("Baby Dragon", {
	health = 380, experience = 185, speed = 88,
	outfit = { look = 271 },
	corpse = 269,
	pushes_items = false,

	retarget = { every = 2, chance = 5 },
	flees_below = 30,

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ["life drain"] = 100, drown = 100, ice = 100, holy = 100, death = 100 },
	immune = { "paralysis", "invisibility", "bleeding" },

	attacks = {
		{ "melee", damage = 0 },
	},

	armor = 25, defense = 38, mitigation = 1.24,
})
