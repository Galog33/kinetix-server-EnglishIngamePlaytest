monster("Stonecracker", {
	description = "Stonecracker",
	health = 6500, experience = 3500, speed = 140,
	outfit = { look = 55 },
	corpse = 5999,
	reward_boss = true,

	retarget = { every = 5, chance = 8 },
	avoids = { "energy" },

	shouts = { "HUAHAHA!" },

	loot = {
		{ 3031, chance = 76.225, count = 100 }, -- gold coin
		{ 5893, chance = 64.8 }, -- perfect behemoth fang
		{ 5930, chance = 50.5 }, -- behemoth claw
		{ 3577, chance = 36.2 }, -- meat
		{ 3304, chance = 14.8 }, -- crowbar
		{ 7368, chance = 11.225, count = 2 }, -- assassin star
		{ "great health potion", chance = 10 }, -- ASSUMED(15.40): the chance
		{ 3383, chance = 7.65 }, -- dark armor
		{ 3033, chance = 7.65, count = 2 }, -- small amethyst
		{ 3275, chance = 7.65 }, -- double axe
		{ "big bone", chance = 5.3 }, -- ASSUMED(15.40): the chance
		{ "shiny stone", chance = 4.7 }, -- ASSUMED(15.40): the chance
		{ "two handed sword", chance = 3.1 }, -- ASSUMED(15.40): the chance
		{ "strange symbol", chance = 2.5 }, -- ASSUMED(15.40): the chance
		{ "giant sword", chance = 2 }, -- ASSUMED(15.40): the chance
		{ "war axe", chance = 1.4 }, -- ASSUMED(15.40): the chance
		{ "steel boots", chance = 0.91 }, -- ASSUMED(15.40): the chance
	},

	resists = { physical = 1, energy = 30, earth = 75, fire = 40, holy = 1 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 564 } },
		{ element = "earth", damage = { 200, 280 }, chance = 20, range = 7, missile = "large rock" },
	},

	armor = 40, defense = 45, mitigation = 3.09,
	defenses = {
		{ hastens = { by = 0.36, lasts = 4 }, chance = 10, effect = "red magic" },
		{ heals = { 500, 600 }, chance = 10, effect = "blue magic" },
	},
})
