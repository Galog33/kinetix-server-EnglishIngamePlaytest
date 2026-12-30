monster("Mephiles", {
	description = "Mephiles",
	health = 415, experience = 415, speed = 150,
	outfit = { look = 237 },
	corpse = 6363,
	reward_boss = true,

	boss = { number = 566, rank = "bane" },

	retarget = { every = 5, chance = 8 },
	distance = 3,
	avoids = { "energy", "poison" },

	says = {
		"I have a contract here which you should sign!",
		"I sence so much potential in you. It's almost a shame I have to kill you.",
		"Yes, slay me for the loot I might have. Give in to your greed.",
		"Wealth, Power, it is all at your fingertips. All you have to do is a bit blackmailing and bullying.",
		"Come on. being a bit evil won't hurt you.",
	},

	loot = {
		{ 3031, chance = 2, count = 95 }, -- gold coin
		{ 3035, chance = 30, count = 9 }, -- platinum coin
		{ 9376, chance = 1 }, -- stale bread of ancientness
		{ 9387, chance = 1 }, -- poet's fencing quill
		{ 9400, chance = 1 }, -- rain coat
		{ 3537, chance = 1 }, -- white knight
	},

	resists = { physical = -10, earth = 50, fire = 100, ["life drain"] = 100, ice = -10, holy = -5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 35 }, every = 1.2 },
		{ element = "fire", damage = { 15, 45 }, every = 1.5, chance = 70, range = 7, radius = 2, effect = "fire area", missile = "fire", aim = "target" },
	},

	armor = 30, defense = 35, mitigation = 0.64,
	defenses = {
		{ hastens = { by = 0.4, lasts = 40 }, every = 1, chance = 40, effect = "red magic" },
		{ invisible = 10, every = 4, chance = 50, effect = "red magic" },
	},
})
