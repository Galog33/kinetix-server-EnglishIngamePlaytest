monster("Spidris Elite Summon", {
	name = "Spidris Elite",
	health = 5000, experience = 4000, speed = 197,
	outfit = { look = 457 },
	race = "venom",
	corpse = 13870,

	retarget = false,
	prefers = { nearest = 100 },
	steady = 95,
	avoids = { "fire", "energy", "poison" },

	resists = { earth = 100, holy = -10 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", skill = 75, attack = 82 },
	},

	armor = 30, defense = 30,
})
