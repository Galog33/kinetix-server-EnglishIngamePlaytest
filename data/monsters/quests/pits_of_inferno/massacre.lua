monster("Massacre", {
	description = "Massacre",
	health = 32000, experience = 20000, speed = 215,
	outfit = { look = 244 },
	corpse = 6335,
	reward_boss = true,

	boss = { number = 305, rank = "nemesis" },

	retarget = { every = 2, chance = 5 },

	shouts = { "HATE! HATE! KILL! KILL!", "GRRAAARRRHH!", "GRRRR!" },

	loot = {
		{ 3116, chance = 5.88 }, -- big bone
		{ 6499 }, -- demonic essence
		{ 239, chance = 5.88 }, -- great health potion
		{ 238, chance = 5.88 }, -- great mana potion
		{ 3031, chance = 94.12, count = 157 }, -- gold coin
		{ 3422, chance = 0.5 }, -- great shield
		{ 3577, chance = 88.24, count = 9 }, -- meat
		{ 5021, chance = 82.35, count = 7 }, -- orichalcum pearl
		{ 3106, chance = 64.71 }, -- old twig
		{ 3035, chance = 58.82, count = 6 }, -- platinum coin
		{ 6540 }, -- piece of massacre's shell
		{ 5944 }, -- soul orb
		{ 3340, chance = 1 }, -- heavy mace
		{ 7403, chance = 0.9 }, -- berserker
		{ 3360, chance = 3.5 }, -- golden armor
		{ 6104, chance = 1.2 }, -- jewel case
	},

	resists = { energy = -1, earth = 1, fire = 100, ice = 10, death = -10 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", skill = 160, attack = 200 },
		{ element = "physical", damage = { 0, 1100 }, chance = 12, range = 7, effect = "explosion", missile = "large rock" },
	},

	armor = 45, defense = 65,
	defenses = {
		{ hastens = { by = 0.79, lasts = 10 }, chance = 8, effect = "red magic" },
		{ heals = { 600, 1090 }, chance = 25, effect = "burning" },
	},
})
