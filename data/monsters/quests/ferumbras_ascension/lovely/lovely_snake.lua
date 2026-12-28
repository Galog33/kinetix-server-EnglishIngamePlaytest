monster("Lovely Snake", {
	name = "Lonely Snake",
	health = 15, experience = 10, speed = 60,
	outfit = { look = 28 },
	corpse = 3998,
	mana = 205, pushes_items = false, pushes_creatures = false,

	retarget = false,

	says = { "Zzzzzzt" },

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ["life drain"] = 100, ice = 100, holy = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 10, attack = 8, over_time = { condition = "poison", total = 20, every = 4 } },
	},

	defense = 1,
})
