monster("Zoralurk", {
	description = "Zoralurk",
	health = 55000, experience = 30000, speed = 200,
	outfit = { look = 12, body = 98, legs = 86, feet = 94 },
	race = "undead",
	corpse = 6068,
	reward_boss = true,

	retarget = { every = 10, chance = 20 },
	steady = 98,

	shouts = { "I AM ZORALURK, THE DEMON WITH A THOUSAND FACES", "BRING IT, COCKROACHES!" },

	loot = {
		{ "white pearl", chance = 10, count = 5 },
		{ "gold coin", count = 100 },
		{ "gold coin", chance = 50, count = 90 },
		{ "boots of haste", chance = 16.033 },
		{ "giant sword", chance = 60 },
		{ "bright sword", chance = 20 },
		{ "bright sword", chance = 20 },
		{ "warlord sword", chance = 6 },
		{ "patched boots", chance = 7 },
		{ 3123, chance = 16 }, -- worn leather boots
	},

	resists = { physical = 60, energy = 60, earth = 80, fire = 100, ice = 50, holy = 40, death = 90 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1013 } },
		{ element = "energy", damage = { 600, 900 }, every = 1, chance = 12, radius = 7, effect = "energy hit" },
		{ element = "earth", damage = { 400, 800 }, every = 1, chance = 12, radius = 7, effect = "small plants" },
		{ element = "mana drain", damage = { 500, 800 }, chance = 25, range = 7, effect = "blue magic" },
		{ element = "fire", damage = { 200, 600 }, every = 3, chance = 35, range = 7, radius = 7, effect = "fire area", missile = "fire", aim = "target" },
	},

	armor = 55, defense = 65,
	defenses = {
		{ heals = { 300, 800 }, chance = 35, effect = "blue magic" },
		{ hastens = { by = 0.44, lasts = 6 }, every = 4, chance = 80, effect = "red magic" },
		{ becomes = { monster = "behemoth", lasts = 10 }, chance = 10, effect = "dung" },
		{ becomes = { monster = "fire devil", lasts = 10 }, chance = 10, effect = "dung" },
		{ becomes = { monster = "giant spider", lasts = 10 }, chance = 10, effect = "dung" },
		{ becomes = { monster = "undead dragon", lasts = 10 }, chance = 10, effect = "dung" },
		{ becomes = { monster = "lost soul", lasts = 10 }, chance = 10, effect = "dung" },
	},

	summons = {
		most = 2,
		{ "demon", every = 4, chance = 50 },
	},
})
