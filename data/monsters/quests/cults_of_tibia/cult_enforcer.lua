monster("Cult Enforcer", {
	health = 1150, experience = 1000, speed = 130,
	outfit = { look = 134, head = 95, body = 19, legs = 57, feet = 76, addons = 1 },
	corpse = 22017,
	pushes_creatures = false,

	bestiary = {
		number = 1513, class = "human", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Forbidden Temple (Carlin).",
	},

	retarget = { every = 4, chance = 20 },
	avoids = { "fire", "energy", "poison" },

	says = { "No one will stop us!" },

	loot = {
		{ 3031, chance = 100, count = 70 }, -- gold coin
		{ 3577, chance = 10.9 }, -- meat
		{ 239, chance = 6.19 }, -- great health potion
		{ "cultish robe", chance = 5.08 },
		{ 3028, chance = 2.81 }, -- small diamond
		{ 3269, chance = 2.75 }, -- halberd
		{ "small emerald", chance = 2.69 },
		{ "small amethyst", chance = 2.3 },
		{ 3572, chance = 1 }, -- scarf
		{ 3279, chance = 0.73 }, -- war hammer
		{ 3048, chance = 0.7, count = 2 }, -- might ring
		{ 3415, chance = 0.33 }, -- guardian shield
		{ 3371, chance = 0.23 }, -- knight legs
		{ 3369, chance = 0.2 }, -- warrior helmet
		{ "piggy bank", chance = 0.0621 },
	},

	resists = { physical = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 10, 360 } },
	},

	armor = 30, defense = 50, mitigation = 1.96,
	defenses = {
		{ heals = { 150, 200 }, every = 4, chance = 25, effect = "blue magic" },
	},
})
