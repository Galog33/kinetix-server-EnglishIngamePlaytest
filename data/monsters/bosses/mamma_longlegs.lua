-- ASSUMED(15.40): how often each attack comes, its speed, like the The Old Widow.
monster("Mamma Longlegs", {
	description = "Mamma Longlegs",
	health = 1800, experience = 2200, speed = 219,
	outfit = { look = 208 },
	corpse = 5977,
	prey = false,

	avoids = { "fire" },

	loot = {
		{ "platinum coin", count = 10 },
		{ "gold coin", count = 100 },
		{ "spider silk", chance = 74.7, count = 2 },
		{ "great health potion", chance = 54.5, count = 4 },
		{ 3053, chance = 36.8 }, -- time ring
		{ 3049, chance = 32 }, -- stealth ring
		{ 3051, chance = 30 }, -- energy ring
		{ "steel helmet", chance = 12.3 },
		{ "platinum amulet", chance = 8.3 },
		{ "knight legs", chance = 7.91 },
		{ "knight armor", chance = 5.93 },
		{ "spool of yarn", chance = 1.19 },
		{ "bloody edge", chance = 0.395 },
		{ "dreaded cleaver", chance = 0.2 }, -- ASSUMED(15.40): the chance
	},

	resists = { energy = 15, earth = 100, fire = 10, ice = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 400 } },
		{ element = "earth", damage = { 0, 225 }, chance = 18, range = 7, effect = "poison hit", missile = "poison" },
		{ slows = { by = 0.5, lasts = 5 }, chance = 10, radius = 4, effect = "stun" },
		{ over_time = { condition = "poison", total = 360, every = 4 }, chance = 15, range = 7, missile = "poison" },
		{ element = "earth", damage = { 50, 150 }, chance = 14, range = 7, radius = 3, effect = "poison area", missile = "poison", aim = "target" },
	},

	armor = 58, defense = 58, mitigation = 2.45,
	defenses = {
		{ heals = { 150, 200 }, chance = 15, effect = "blue magic" },
	},
})
