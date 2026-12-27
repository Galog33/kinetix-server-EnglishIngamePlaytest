monster("Ribstride", {
	description = "Ribstride",
	health = 1000, experience = 1100, speed = 105,
	outfit = { look = 101 },
	race = "undead",
	corpse = 6030,

	avoids = { "fire", "energy", "poison" },

	loot = {
		{ 10277 }, -- bony tail
		{ 5925, chance = 98.91, count = 3 }, -- hardened bone
		{ 3035, chance = 98.91, count = 8 }, -- platinum coin
		{ 3028, chance = 61.96, count = 4 }, -- small diamond
		{ 3441, chance = 60 }, -- bone shield
		{ 3732, chance = 60, count = 4 }, -- green mushroom
		{ 10244, chance = 29 }, -- bonebeast trophy
		{ 5741, chance = 8.7 }, -- skull helmet
		{ 12304, chance = 2 }, -- maxilla maximus
	},

	resists = { earth = 100, fire = -10, ["life drain"] = 100, drown = 100, holy = -20, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 200 }, over_time = { condition = "poison", total = 5, every = 4 } },
		{ element = "life drain", damage = { 25, 47 }, chance = 10, radius = 3, effect = "red magic" },
		{ element = "earth", damage = { 50, 90 }, chance = 15, range = 7, effect = "poison area", missile = "poison" },
		-- poison
		{ over_time = { condition = "poison", total = { 50, 60 }, every = 2 }, chance = 10, radius = 3, effect = "poison area" },
		-- poison
		{ over_time = { condition = "poison", total = { 70, 80 }, every = 2 }, chance = 10, length = 6, spread = 3, effect = "poison area" },
		{ slows = { by = 0.3, lasts = 13 }, chance = 15 },
	},

	armor = 35, defense = 35,
	defenses = {
		{ heals = { 30, 50 }, chance = 15, effect = "poison hit" },
	},
})
