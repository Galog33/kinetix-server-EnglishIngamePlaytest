monster("Hacker", {
	health = 430, experience = 45, speed = 125,
	outfit = { look = 8 },
	corpse = 5980,

	retarget = { every = 5, chance = 8 },
	flees_below = 429,

	says = {
		"Feel the wrath of me dos attack!",
		"You're next!",
		"Gimme free gold!",
		"Me sooo smart!",
		"Me have a cheating link for you!",
		"Me is GM!",
		"Gimme your password!",
		"Me just need the code!",
		"Me not stink!",
		"Me other char is highlevel!",
	},

	loot = {
		{ 2914, chance = 6.666 }, -- lamp
		{ "gold coin", count = 12 },
		{ "battle axe", chance = 5 },
		{ "halberd", chance = 10 },
		{ "axe", chance = 10 },
		{ "war hammer", chance = 5 },
		{ "ham", chance = 50 },
		{ 6570, chance = 5.538 }, -- surprise bag
		{ 6571, chance = 1.538 }, -- surprise bag
	},

	resists = { fire = 100 },

	attacks = {
		{ "melee", damage = { 0, 83 }, every = 1 },
	},

	armor = 15, defense = 12, mitigation = 0.57,
	defenses = {
		{ hastens = { by = 0.29, lasts = 6 }, every = 1, chance = 15, effect = "red magic" },
		{ becomes = { monster = "pig", lasts = 0.5 }, every = 10, chance = 15, effect = "red magic" },
	},
})
