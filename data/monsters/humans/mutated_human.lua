monster("Mutated Human", {
	health = 240, experience = 150, speed = 77,
	outfit = { look = 323 },
	corpse = 5798,
	illusionable = true,

	bestiary = {
		number = 521, class = "human", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Alchemist Quarter and Factory Quarter (Yalahar), Robson's Isle, Tiquanda Laboratory.",
	},

	prefers = { nearest = 100 },
	avoids = { "fire", "energy" },

	says = {
		"Take that creature off my back!! I can feel it!",
		"You will regret interrupting my studies!",
		"You will be the next infected one... CRAAAHHH!",
		"Science... is a curse.",
		"Run as fast as you can.",
		"Oh by the gods! What is this... aaaaaargh!",
	},

	loot = {
		{ "gold coin", chance = 44, count = 80 },
		{ "gold coin", chance = 44, count = 50 },
		{ "strange talisman", chance = 4.98 },
		{ "silver amulet", chance = 0.07 },
		{ "fishbone", chance = 10.05 },
		{ 3264, chance = 5.03 }, -- sword
		{ "scale armor", chance = 8.08 },
		{ 3607, chance = 8 }, -- cheese
		{ "fern", chance = 0.42 },
		{ "worm", chance = 7.11, count = 2 },
		{ "peanut", chance = 0.58 },
		{ 8894, chance = 0.19 }, -- heavily rusted armor
		{ "mutated flesh", chance = 19.94 },
	},

	resists = { earth = 100, ["life drain"] = 100, drown = 100, ice = 20, holy = -25, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 90 }, over_time = { condition = "poison", total = 60, every = 4 } },
		{ element = "death", damage = { 50, 60 }, chance = 15, length = 3, spread = 1, effect = "poison area" },
		-- poison
		{ over_time = { condition = "poison", total = { 190, 280 }, every = 2 }, chance = 20, effect = "poison hit" },
		{ slows = { by = 0.6, lasts = 30 }, chance = 10, range = 7, effect = "stun" },
	},

	armor = 14, defense = 15, mitigation = 0.59,
	defenses = {
		{ hastens = { by = 0.22, lasts = 5 }, chance = 15, effect = "green rings" },
	},
})
