monster("Hide", {
	description = "Hide",
	health = 500, experience = 240, speed = 140,
	outfit = { look = 219 },
	race = "venom",
	corpse = 6060,
	reward_boss = true, pushes_creatures = false,

	retarget = { every = 5, chance = 8 },

	loot = {
		{ 3035, count = 5 }, -- platinum coin
		{ 3351, chance = 50 }, -- steel helmet
		{ 5879, chance = 50 }, -- spider silk
		{ 830, chance = 50 }, -- terra hood
		{ 3371, chance = 50 }, -- knight legs
		{ 3053, chance = 33.333 }, -- time ring
	},

	resists = { physical = 40, energy = 10, earth = 100, fire = -15, ice = -15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 140 } },
		{ "melee", skill = 60, attack = 40, over_time = { condition = "poison", total = 80, every = 4 } },
	},

	armor = 25, defense = 40, mitigation = 0.71,
	defenses = {
		{ hastens = { by = 0.34, lasts = 5 }, chance = 10, effect = "red magic" },
	},
})
