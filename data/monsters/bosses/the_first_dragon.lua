monster("The First Dragon", {
	description = "the first dragon",
	health = 50000, experience = 9000, speed = 175,
	outfit = { look = 947, head = 94, body = 80, legs = 101, feet = 79, addons = 3 },
	corpse = 25065,
	illusionable = true, reward_boss = true,

	boss = { number = 1368, rank = "nemesis" },

	retarget = false,
	events = { "FirstDragonDeath" },

	resists = { ["life drain"] = 100, drown = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 120, attack = 130 },
		{ element = "fire", damage = { 410, 695 }, chance = 20, range = 5, radius = 5, effect = "fire area", aim = "target" },
		{ slows = { by = 0.6, lasts = 10 }, chance = 20, radius = 7, effect = "red magic" },
		{ element = "fire", damage = { 1010, 1995 }, chance = 20, length = 9, spread = 3, effect = "fire area" },
		{ element = "fire", damage = { 410, 595 }, chance = 20, radius = 7, effect = "burning" },
		{ element = "life drain", damage = { 150, 280 }, chance = 20, radius = 6, effect = "red magic" },
	},

	armor = 52, defense = 64,
	defenses = {
		{ heals = { 1500, 4500 }, chance = 15, effect = "blue magic" },
	},
})
