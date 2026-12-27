monster("Corrupted Soul", {
	health = 1100, experience = 1300, speed = 105,
	outfit = { look = 355 },
	race = "undead",

	retarget = { every = 2, chance = 5 },
	prefers = { nearest = 100 },
	events = { "CorruptedSoul" },

	resists = { earth = 1 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 60, attack = 60 },
		{ "souleater drown", chance = 9 },
		{ element = "ice", damage = { 50, 100 }, chance = 8, radius = 1, effect = "ice attack", missile = "ice", aim = "target" },
		{ element = "life drain", damage = { 10, 60 }, chance = 14, radius = 4, effect = "red magic" },
		{ "souleater wave", damage = { 100, 210 }, chance = 12 },
	},

	armor = 25, defense = 20, mitigation = 0.51,
	defenses = {
		{ invisible = 10, chance = 12, effect = "poff" },
		{ heals = { 130, 205 }, chance = 16, effect = "red magic" },
	},
})
