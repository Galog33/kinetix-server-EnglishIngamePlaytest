monster("Vicious Squire", {
	health = 1000, experience = 900, speed = 130,
	outfit = { look = 131, head = 97, body = 24, legs = 73, feet = 116, addons = 1 },
	corpse = 22017,
	pushes_creatures = false,

	bestiary = {
		number = 1145, class = "human", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Old Fortress (north of Edron), Old Masonry, Forbidden Temple (Carlin).",
	},

	retarget = { every = 4, chance = 20 },
	avoids = { "fire" },

	says = {
		"Your stuff will be mine soon!",
		"I'll cut you a bloody grin!",
		"For hurting me, my sire will kill you!",
		"You shouldn't have come here!",
	},

	loot = {
		{ 3031, chance = 100, count = 70 }, -- gold coin
		{ 3446, chance = 20, count = 10 }, -- bolt
		{ 3349, chance = 13 }, -- crossbow
		{ 3577, chance = 10.8 }, -- meat
		{ 239, chance = 5.84 }, -- great health potion
		{ "small amethyst", chance = 2.58 },
		{ 3269, chance = 2.48 }, -- halberd
		{ "small emerald", chance = 2.43 },
		{ 3028, chance = 2.38 }, -- small diamond
		{ 3279, chance = 0.716 }, -- war hammer
		{ 3572, chance = 0.579 }, -- scarf
		{ 3048, chance = 0.447 }, -- might ring
		{ 3415, chance = 0.33 }, -- guardian shield
		{ 3371, chance = 0.23 }, -- knight legs
		{ 3369, chance = 0.2 }, -- warrior helmet
		{ "piggy bank", chance = 0.0464 },
	},

	resists = { physical = 10, energy = 40, earth = 50, fire = 30, ice = 10, holy = 50, death = -20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 10, 175 } },
		{ element = "physical", damage = { 10, 100 }, chance = 40, range = 7, missile = "bolt" },
	},

	armor = 30, defense = 50, mitigation = 1.96,
	defenses = {
		{ heals = { 20, 80 }, every = 4, chance = 25, effect = "blue magic" },
	},
})
