monster("Greedbeast", {
	health = 10000, experience = 0, speed = 200,
	outfit = { look = 101 },
	race = "undead",

	prefers = { nearest = 100 },
	avoids = { "fire", "energy" },
	events = { "GreedMonsterDeath" },

	resists = { earth = 100, fire = -10, ["life drain"] = 100, drown = 100, holy = -25, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 500 }, over_time = { condition = "poison", total = 100, every = 4 } },
		{ element = "earth", damage = { 50, 90 }, chance = 15, range = 7, effect = "poison area", missile = "poison" },
		{ element = "life drain", damage = { 25, 47 }, chance = 10, radius = 3, effect = "red magic" },
		-- poison
		{ over_time = { condition = "poison", total = { 200, 400 }, every = 2 }, chance = 10, radius = 3, effect = "poison area" },
		-- poison
		{ over_time = { condition = "poison", total = { 200, 400 }, every = 2 }, chance = 10, length = 6, effect = "poison area" },
		{ slows = { by = 0.6, lasts = 13 }, chance = 15 },
	},

	armor = 80, defense = 70, mitigation = 1.15,
	defenses = {
		{ heals = { 50, 60 }, chance = 15, effect = "poison hit" },
	},
})
