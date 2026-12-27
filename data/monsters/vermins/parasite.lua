monster("Parasite", {
	health = 550, experience = 0, speed = 87,
	outfit = { look = 82 },
	race = "venom",
	corpse = 6023,
	illusionable = true, pushes_items = false, pushes_creatures = false,

	retarget = false,
	prefers = { nearest = 100 },
	avoids = { "energy" },
	events = { "ParasiteDeath" },

	resists = { fire = 100, holy = -20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 100 }, over_time = { condition = "poison", total = 40, every = 4 } },
	},

	armor = 15, defense = 15, mitigation = 0.56,
})
