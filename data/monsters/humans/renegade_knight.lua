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
		{ 3031, chance = 100, count = 100 }, -- gold coin
		{ "platinum coin", chance = 25.2, count = 2 },
		{ 3577, chance = 9.28 }, -- meat
		{ 239, chance = 7.01 }, -- great health potion
		{ 11510, chance = 6.03 }, -- scroll of heroic deeds
		{ "two handed sword", chance = 5.12 },
		{ "small ruby", chance = 3.7 },
		{ "red piece of cloth", chance = 1.77 },
		{ 11450, chance = 1.57 }, -- small notebook
		{ "war hammer", chance = 1 },
		{ 3381, chance = 0.656 }, -- crown armor
		{ 3382, chance = 0.586 }, -- crown legs
		{ 3385, chance = 0.567 }, -- crown helmet
		{ 3280, chance = 0.53 }, -- fire sword
		{ 3419, chance = 0.21 }, -- crown shield
		{ "piggy bank", chance = 0.112 },
	},

	resists = { physical = 15, energy = 35, earth = 20, fire = 20, holy = 50, death = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 10, 175 } },
	},

	armor = 38, defense = 50, mitigation = 2.31,
	defenses = {
		{ heals = { 200, 250 }, every = 4, chance = 25, effect = "blue magic" },
	},
})
