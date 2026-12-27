monster("Earworm", {
	health = 4000, experience = 2000, speed = 77,
	outfit = { look = 26 },
	corpse = 31662,

	prefers = { nearest = 100 },

	loot = {
		{ "platinum coin", chance = 82, count = 2 },
		{ "envenomed arrow", chance = 68, count = 47 },
		{ "earth arrow", chance = 65, count = 21 },
		{ "worm", chance = 61.5, count = 3 },
		{ "lump of dirt", chance = 42 },
		{ "green memory shard", chance = 35 },
		{ "blue memory shard", chance = 35 },
		{ "violet memory shard", chance = 32 },
		{ "terra amulet", chance = 26 },
		{ "terra hood", chance = 16.5 },
		{ "sacred tree amulet", chance = 12.3 },
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 240 }, over_time = { condition = "poison", total = 25, every = 4 } },
		{ element = "earth", damage = { 320, 450 }, chance = 15, range = 5, effect = "green sound", missile = "poison" },
		{ element = "earth", damage = { 280, 350 }, chance = 12, radius = 3, effect = "groundshaker" },
	},

	armor = 46, defense = 46, mitigation = 1.29,
})
