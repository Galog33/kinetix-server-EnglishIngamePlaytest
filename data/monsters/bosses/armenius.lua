monster("Armenius (Creature)", {
	name = "Armenius",
	description = "Armenius",
	health = 550, experience = 500, speed = 110,
	outfit = { look = 68 },
	race = "undead",
	corpse = 6006,

	retarget = { every = 5, chance = 8 },

	says = {
		"You know what, I changed my mind. BRING IT!",
		"You little fool will see what you get for messing with us.",
		"Not even Julius will be able to stop us!",
	},
	shouts = { "BLOOD!" },

	resists = { holy = -50 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 50, attack = 50 },
		{ element = "life drain", damage = { 50, 200 }, chance = 20, range = 1, radius = 1, effect = "small clouds", aim = "target" },
		{ slows = { by = 0.4, lasts = 60 }, chance = 15, radius = 1, effect = "red magic" },
	},

	armor = 30, defense = 30,
	defenses = {
		{ becomes = { monster = "bat", lasts = 5 }, chance = 10, effect = "groundshaker" },
		{ hastens = { by = 0.3, lasts = 3 }, chance = 15, effect = "red magic" },
		{ heals = { 15, 25 }, chance = 15 },
	},
})
