monster("Renegade Knight", {
	health = 1450, experience = 1200, speed = 135,
	outfit = { look = 268, head = 97, body = 113, legs = 76, feet = 98, addons = 2 },
	corpse = 22020,
	pushes_creatures = false,

	bestiary = {
		number = 1146, class = "human", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Old Fortress (north of Edron), Old Masonry, Forbidden Temple (Carlin).",
	},

	retarget = { every = 4, chance = 20 },
	avoids = { "fire", "energy", "poison" },

	says = {
		"I'll teach you a lesson!",
		"Feel my steel!",
		"Take this!",
		"Let's see how good you are!",
		"A challenge at last!",
	},

	loot = {
		{ 3447, chance = 90.45, count = 10 }, -- arrow
		{ 3031, chance = 75.41, count = 30 }, -- gold coin
		{ 3592, chance = 1.21 }, -- grapes
		{ 239, chance = 1.21 }, -- great health potion
		{ 3577, chance = 1.21, count = 2 }, -- meat
		{ 7364, chance = 1.21, count = 4 }, -- sniper arrow
		{ 3381, chance = 0.21 }, -- crown armor
		{ 3385, chance = 0.31 }, -- crown helmet
		{ 3419, chance = 0.21 }, -- crown shield
		{ 3382, chance = 0.11 }, -- crown legs
		{ 3280, chance = 0.31 }, -- fire sword
		{ 3269, chance = 1.61 }, -- halberd
		{ 3658, chance = 0.51 }, -- red rose
		{ 3003, chance = 1.51 }, -- rope
		{ 2815, chance = 0.91 }, -- scroll
		{ 11510, chance = 0.91 }, -- scroll of heroic deeds
		{ 11450, chance = 0.91 }, -- small notebook
		{ 3004, chance = 0.51 }, -- wedding ring
	},

	resists = { physical = 15, energy = 35, earth = 20, fire = 20, holy = 50, death = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 10, 175 } },
	},

	armor = 38, defense = 50, mitigation = 1.46,
	defenses = {
		{ heals = { 200, 250 }, every = 4, chance = 25, effect = "blue magic" },
	},
})
