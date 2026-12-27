monster("Bones", {
	description = "Bones",
	health = 9500, experience = 3750, speed = 150,
	outfit = { look = 231 },
	race = "undead",
	corpse = 6305,
	reward_boss = true,

	retarget = { every = 5, chance = 8 },
	flees_below = 1,

	says = { "Your new name is breakfast.", "Keep that dog away!", "Out Fluffy! Out! Bad dog!", "Ahh, my old bones ..." },

	loot = {
		{ "gold coin", count = 100 },
		{ "gold coin", chance = 50, count = 90 },
		{ 3091, chance = 10 }, -- sword ring
		{ "broadsword", chance = 4 },
		{ "magic plate armor", chance = 2 },
		{ "spectral stone", chance = 0.8 },
		{ "skull helmet", chance = 50 },
		{ "soul orb", chance = 10 },
		{ 6299, chance = 4 }, -- death ring
		{ "demonic essence", chance = 1.538 },
		{ 6570, chance = 5.538, count = 3 }, -- surprise bag
		{ 6571, chance = 1.538 }, -- surprise bag
		{ "dragonbone staff", chance = 50 },
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 845 } },
		{ element = "life drain", damage = { 400, 600 }, every = 1, chance = 13, radius = 1, aim = "target" },
		{ element = "death", damage = { 180, 500 }, every = 3, chance = 34, range = 1, radius = 1, missile = "death", aim = "target" },
	},

	armor = 50, defense = 55, mitigation = 2,
	defenses = {
		{ heals = { 60, 100 }, every = 5, chance = 25, effect = "blue magic" },
	},
})
