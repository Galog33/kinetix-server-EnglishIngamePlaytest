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
		{ "platinum coin", chance = 82, count = 4 }, -- ASSUMED(15.40): the chance
		{ "gold coin", chance = 50, count = 90 },
		{ "skull helmet", chance = 50 },
		{ "dragonbone staff", chance = 50 },
		{ 3091, chance = 10 }, -- sword ring
		{ "soul orb", chance = 10 },
		{ "small sapphire", chance = 8, count = 2 }, -- ASSUMED(15.40): the chance
		{ 6570, chance = 5.538, count = 3 }, -- surprise bag
		{ "broadsword", chance = 4 },
		{ 6299, chance = 4 }, -- death ring
		{ "magic plate armor", chance = 2 },
		{ "demonic essence", chance = 1.538 },
		{ 6571, chance = 1.538 }, -- surprise bag
		{ "life crystal", chance = 1.1 }, -- ASSUMED(15.40): the chance
		{ "spectral stone", chance = 0.8 },
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 845 } },
		{ element = "life drain", damage = { 400, 600 }, every = 1, chance = 13, radius = 1, aim = "target" },
		{ element = "death", damage = { 180, 500 }, every = 3, chance = 34, range = 1, radius = 1, missile = "death", aim = "target" },
	},

	armor = 50, defense = 55, mitigation = 3.19,
	defenses = {
		{ heals = { 60, 100 }, every = 5, chance = 25, effect = "blue magic" },
	},
})
