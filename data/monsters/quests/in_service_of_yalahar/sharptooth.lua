monster("Sharptooth", {
	description = "Sharptooth",
	health = 3100, experience = 3000, speed = 145,
	outfit = { look = 20 },
	corpse = 6067,
	light = { level = 2, color = 35 },
	reward_boss = true,

	retarget = { every = 5, chance = 8 },

	says = { "Gnarrr!", "Tcharrr!", "Rrrah!", "Rraaar!" },

	loot = {
		{ "gold coin", chance = 75, count = 13 }, -- ASSUMED(15.40): the chance
		{ 3111, chance = 50 }, -- fishbone
	},

	resists = { energy = -5, earth = 80, fire = 100, drown = 100 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 500 } },
	},

	armor = 20, defense = 29, mitigation = 2.33,
	defenses = {
		{ hastens = { by = 0, lasts = 10 }, chance = 15, effect = "green magic" },
		{ heals = { 200, 240 }, chance = 12, effect = "blue magic" },
	},
})
