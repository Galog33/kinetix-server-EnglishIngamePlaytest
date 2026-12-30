monster("Mahrdis", {
	description = "Mahrdis",
	health = 3900, experience = 3050, speed = 170,
	outfit = { look = 86 },
	race = "undead",
	corpse = 6025,

	boss = { number = 86, rank = "bane" },

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 80, weakest = 10, most_harmful = 10 },
	avoids = { "fire", "energy", "poison" },

	says = {
		"Ashes to ashes!",
		"Fire, Fire!",
		"The eternal flame demands its due!",
		"This is why I'm hot.",
		"May my flames engulf you!",
		"Burnnnnnnnnn!",
	},

	loot = {
		{ "burning heart" },
		{ "gold coin", chance = 50, count = 80 },
		{ "gold coin", chance = 50, count = 70 },
		{ "gold coin", chance = 50, count = 64 },
		{ "small ruby", chance = 12.2, count = 3 },
		{ "great health potion", chance = 10.2 },
		{ 3052, chance = 6.74 }, -- life ring
		{ "fire axe", chance = 0.75 },
		{ 3039, chance = 0.665 }, -- red gem
		{ "holy falcon", chance = 0.5 },
		{ "phoenix shield", chance = 0.3 },
		{ "mini mummy", chance = 0.111 },
	},

	resists = { energy = 45, fire = 100, ice = -25, holy = -22, death = 100 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 400 }, over_time = { condition = "poison", total = 65, every = 4 } },
		{ element = "physical", damage = { 60, 600 }, every = 1.6, chance = 7, range = 1, effect = "red magic" },
		{ element = "fire", damage = { 60, 600 }, every = 1, chance = 7, range = 7, effect = "fire area", missile = "fire" },
		{ slows = { by = 0.85, lasts = 50 }, chance = 13, range = 7, effect = "red magic" },
		{ element = "fire", damage = { 80, 800 }, chance = 34, radius = 3, effect = "explosion" },
		{ leaves = "fire field", every = 1, chance = 12, radius = 4, effect = "blocked hit" },
		-- fire
		{ over_time = { condition = "fire", total = { 50, 500 }, every = 2 }, chance = 13, length = 8, spread = 3, effect = "explosion hit" },
	},

	armor = 20, defense = 30,
	defenses = {
		{ heals = { 20, 800 }, every = 1, chance = 20, effect = "blue magic" },
	},

	summons = {
		most = 4,
		{ "Fire Elemental", chance = 30 },
	},
})
