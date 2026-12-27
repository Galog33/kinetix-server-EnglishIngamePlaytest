monster("Floor Blob", {
	health = 1, experience = 0, speed = 0,
	outfit = { look = 459 },
	race = "venom",
	light = { level = 4, color = 186 },
	pushes_creatures = false,

	retarget = { every = 5, chance = 8 },

	says = { "Goumph!", "Oump!" },

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ["life drain"] = 100, drown = 100, ice = 100, holy = 100, death = 100 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = 0 },
	},

	armor = 5, defense = 11,
})
