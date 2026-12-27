monster("Running Elite Orc Guard", {
	health = 950, experience = 0, speed = 117,
	outfit = { look = 2 },
	corpse = 6008,
	hostile = false,

	prefers = { nearest = 100 },
	flees_below = 950,
	avoids = { "energy", "poison" },

	says = { "UAAAAH FETCHI!" },

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ["life drain"] = 100, ["mana drain"] = 100, drown = 100, ice = 100, holy = 100, death = 100 },
	immune = { "invisibility", "bleeding" },

	attacks = {
		{ "melee", damage = 0 },
	},

	armor = 35, defense = 35,
})
