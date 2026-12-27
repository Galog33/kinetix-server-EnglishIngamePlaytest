monster("Professor Maxxen", {
	description = "Professor Maxxen",
	health = 90000, experience = 15500, speed = 170,
	outfit = { look = 679 },
	race = "venom",
	corpse = 21910,
	reward_boss = true,

	boss = { number = 1093, rank = "bane" },

	retarget = { every = 2, chance = 5 },
	events = { "RathletonBossDeath" },

	loot = {
		{ 21901, chance = 1, unique = true }, -- glooth glider casing
		{ 21292, chance = 1 }, -- feedbag
	},

	attacks = {
		{ "melee", skill = 180, attack = 200 },
		{ element = "energy", damage = { 250, 500 }, chance = 11, radius = 8, effect = "energy hit" },
		{ element = "mana drain", damage = { 450, 1500 }, chance = 20, length = 8, effect = "teleport" },
		{ element = "fire", damage = { 450, 500 }, chance = 20, length = 8, effect = "fire attack" },
		{ "war golem skill reducer", chance = 22 },
		{ "war golem electrify", chance = 16, range = 2 },
		{ "glooth fairy skill reducer", chance = 20 },
		{ "glooth fairy paralyze", chance = 9 },
	},

	armor = 40, defense = 45,
	defenses = {
		{ hastens = { by = 0.46, lasts = 4 }, chance = 13, effect = "red magic" },
		{ heals = { 200, 250 }, chance = 20, effect = "blue magic" },
		{ "generator", every = 30, chance = 50 },
		{ "maxxenteleport", chance = 5 },
		{ "glooth fairy healing", every = 1 },
	},

	summons = {
		most = 8,
		{ "walker", chance = 10, most = 2 },
		{ "glooth trasher", chance = 10, most = 2 },
		{ "glooth smasher", chance = 10, most = 2 },
		{ "glooth slasher", chance = 10, most = 2 },
	},
})
