monster("Minishabaal", {
	description = "Minishabaal",
	health = 6000, experience = 4000, speed = 350,
	outfit = { look = 237 },
	corpse = 6363,
	reward_boss = true,

	retarget = { every = 5, chance = 8 },
	distance = 4, flees_below = 350,

	says = {
		"I had Princess Lumelia as breakfast",
		"Naaa-Nana-Naaa-Naaa!",
		"My brother will come and get you for this!",
		"Get them Fluffy!",
		"He He He",
		"Pftt, Ferumbras such an upstart.",
		"My dragon is not that old, it's just second hand.",
		"My other dragon is a red one.",
		"When I am big I want to become the ruthless eighth.",
		"Muahaha!",
	},
	shouts = { "WHERE'S FLUFFY?", "COME HERE FLUFFY" },

	loot = {
		{ 3031, count = 20 }, -- gold coin
		{ 3031, count = 20 }, -- gold coin
		{ 3451, chance = 2.857 }, -- pitchfork
		{ 6299, chance = 1.8 }, -- death ring. ASSUMED(15.40): the chance
		{ 6571, chance = 1.5, count = 5 }, -- surprise bag. ASSUMED(15.40): the chance
		{ 3033, chance = 1.428, count = 2 }, -- small amethyst
		{ 3415, chance = 1.333 }, -- guardian shield
		{ 6499, chance = 1, count = 2 }, -- demonic essence
		{ 5944, chance = 0.909 }, -- soul orb
		{ 5944, chance = 0.909 }, -- soul orb
		{ 3019, chance = 0.909 }, -- demonbone amulet
		{ 3382, chance = 0.8 }, -- crown legs
		{ 3320, chance = 0.666 }, -- fire axe
		{ 3442, chance = 0.5 }, -- tempest shield
		{ "demon helmet", chance = 0.3 }, -- ASSUMED(15.40): the chance
		{ 3420, chance = 0.2 }, -- demon shield
		{ 3364, chance = 0.18 }, -- golden legs
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 70, attack = 95 },
		{ element = "fire", damage = { 80, 350 }, chance = 10, range = 7, radius = 4, effect = "fire area", missile = "fire", aim = "target" },
		{ element = "fire", damage = { 120, 500 }, every = 3, chance = 34, range = 7, radius = 2, effect = "fire area", missile = "fire", aim = "target" },
	},

	armor = 25, defense = 25, mitigation = 2.55,
	defenses = {
		{ heals = { 155, 255 }, every = 1, chance = 50, effect = "blue magic" },
		{ hastens = { by = 0.32, lasts = 4 }, every = 1, chance = 12, effect = "red magic" },
		{ invisible = 10, every = 4, chance = 50, effect = "red magic" },
	},

	summons = {
		most = 3,
		{ "Diabolic Imp", chance = 40 },
	},
})
