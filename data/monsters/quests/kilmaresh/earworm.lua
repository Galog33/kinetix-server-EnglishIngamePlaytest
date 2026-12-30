monster("Earworm", {
	health = 4000, experience = 2000, speed = 77,
	outfit = { look = 26 },
	corpse = 31662,

	prefers = { nearest = 100 },

	loot = {
		{ "platinum coin", chance = 82 },
		{ "envenomed arrow", chance = 68, count = 47 },
		{ "lump of dirt", chance = 10.7 },
		{ "terra amulet", chance = 4.87 },
		{ "green memory shard", chance = 3.92 },
		{ "earth arrow", chance = 3.72, count = 21 },
		{ "terra hood", chance = 3.72 },
		{ "violet memory shard", chance = 3.15 },
		{ "blue memory shard", chance = 3.06 },
		{ "sacred tree amulet", chance = 2.58 },
		{ "worm", chance = 2.01, count = 3 },
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 240 }, over_time = { condition = "poison", total = 25, every = 4 } },
		{ element = "earth", damage = { 320, 450 }, chance = 15, range = 5, effect = "green sound", missile = "poison" },
		{ element = "earth", damage = { 280, 350 }, chance = 12, radius = 3, effect = "groundshaker" },
	},

	armor = 46, defense = 46, mitigation = 2.06,
})
