monster("The Mutated Pumpkin", {
	description = "The Mutated Pumpkin",
	health = 500000, experience = 30000, speed = 200,
	outfit = { look = 292 },
	race = "undead",
	corpse = 8133,
	light = { level = 6, color = 198 },
	reward_boss = true,

	boss = { number = 466, rank = "nemesis" },

	retarget = { every = 5, chance = 8 },
	steady = 85,

	says = {
		"I had the Halloween Hare for breakfast!",
		"Your soul will be mine...wait, wrong line",
		"Trick or treat? I saw death!",
		"No wait! Don't kill me! It's me, your friend!",
		"Bunnies, bah! I'm the real thing!",
		"Muahahahaha!",
		"I've come to avenge all those mutilated pumpkins!",
		"Wait until I get you!",
		"Fear the spirit of Halloween!",
		"You, my little mouse, are doomed.",
	},

	loot = {
		{ "pumpkin" },
		{ "yummy gummy worm", count = 20 },
		{ 3599, chance = 1, count = 50 }, -- candy cane
		{ 6569, chance = 1, count = 50 }, -- candy
		{ "spiderwebs", chance = 1 },
		{ 8178, chance = 1 }, -- toy spider
		{ 6491, chance = 1 }, -- bat decoration
		{ 6525, chance = 1 }, -- skeleton decoration
		{ "bar of chocolate", chance = 1 },
		{ 6570, chance = 1 }, -- surprise bag
		{ 6571, chance = 1 }, -- surprise bag
		{ 2977, chance = 1 }, -- pumpkinhead
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 105, attack = 85 },
		{ element = "mana drain", damage = { 100, 300 }, every = 3, chance = 18, range = 7, effect = "red magic" },
		{ element = "earth", damage = { 100, 300 }, chance = 15, radius = 7, effect = "poison area" },
		{ element = "energy", damage = { 40, 300 }, every = 3, chance = 14, radius = 7, effect = "energy hit" },
		{ element = "death", damage = { 30, 300 }, every = 1, chance = 10, radius = 8, effect = "poff" },
		{ element = "earth", damage = { 100, 300 }, every = 3, chance = 12, length = 8, spread = 3, effect = "plant attack" },
		{ element = "life drain", damage = { 100, 400 }, every = 1, chance = 10, length = 6, spread = 3, effect = "poison hit" },
		{ becomes = { monster = "The Mutated Pumpkin", lasts = 5 }, every = 1, chance = 2, radius = 8, effect = "energy loss" },
	},

	armor = 60, defense = 60, mitigation = 1.59,
	defenses = {
		{ heals = { 2000, 2900 }, every = 4, chance = 15, effect = "blue magic" },
	},
})
