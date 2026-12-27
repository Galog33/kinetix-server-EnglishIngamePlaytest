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
		{ 3577, chance = 36.2 }, -- meat
		{ 5930, chance = 50.5 }, -- behemoth claw
		{ 7368, chance = 11.225, count = 2 }, -- assassin star
		{ 3383, chance = 7.65 }, -- dark armor
		{ 3304, chance = 14.8 }, -- crowbar
		{ 3033, chance = 7.65, count = 2 }, -- small amethyst
		{ 3275, chance = 7.65 }, -- double axe
	},

	resists = { physical = 1, energy = 30, earth = 75, fire = 40, holy = 1 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 564 } },
		{ element = "earth", damage = { 200, 280 }, chance = 20, range = 7, missile = "large rock" },
	},

	armor = 40, defense = 45, mitigation = 1.94,
	defenses = {
		{ hastens = { by = 0.36, lasts = 4 }, chance = 10, effect = "red magic" },
		{ heals = { 500, 600 }, chance = 10, effect = "blue magic" },
	},
})
