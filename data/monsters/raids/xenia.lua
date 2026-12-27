monster("Xenia", {
	description = "Xenia",
	health = 200, experience = 255, speed = 88,
	outfit = { look = 137, head = 95, body = 116, legs = 39, feet = 76 },
	corpse = 18261,
	reward_boss = true, pushes_creatures = false,

	boss = { number = 428, rank = "nemesis" },

	retarget = { every = 5, chance = 8 },
	flees_below = 10,

	says = { "Yeeyeeyeee!", "Fight me if you dare!", "I challenge you!" },

	loot = {
		{ 3114, count = 2 }, -- skull
		{ "gold coin", chance = 66.666, count = 34 },
		{ "sabre", chance = 33 },
		{ "studded shield", chance = 33 },
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 50 } },
		{ drunk = 5, chance = 10, length = 3, spread = 2, effect = "red sound" },
	},

	armor = 15, defense = 15, mitigation = 0.71,
	defenses = {
		{ hastens = { by = 0.32, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
