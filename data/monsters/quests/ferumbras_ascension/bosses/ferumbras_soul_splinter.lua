monster("Ferumbras Soul Splinter", {
	description = "Ferumbras Soul Splinter",
	health = 90000, experience = 35000, speed = 195,
	outfit = { look = 843 },
	race = "venom",

	retarget = { every = 5, chance = 8 },
	events = { "FerumbrasSoulSplinterDeath" },

	resists = { energy = 25, ice = 25, holy = 25 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", skill = 90, attack = 200 },
		-- poison
		{ over_time = { condition = "poison", total = { 250, 520 }, every = 2 }, chance = 20, radius = 6, effect = "poison area" },
		{ "ferumbras electrify", chance = 18 },
		{ element = "mana drain", damage = { 185, 310 }, chance = 16, radius = 6, effect = "red magic" },
		{ element = "life drain", damage = { 200, 450 }, chance = 21, radius = 6, effect = "poff" },
		{ "ferumbras soulfire", chance = 20, range = 7 },
		{ element = "life drain", damage = { 590, 1050 }, chance = 17, length = 8, effect = "poison hit" },
	},

	armor = 100, defense = 120,
	defenses = {
		{ heals = { 600, 2490 }, chance = 23, effect = "green magic" },
		{ heals = { 20000, 35000 }, chance = 3, effect = "green magic" },
		{ hastens = { by = 0.7, lasts = 7 }, chance = 14, effect = "blue magic" },
	},

	summons = {
		most = 3,
		{ "Demon", chance = 11 },
	},
})
