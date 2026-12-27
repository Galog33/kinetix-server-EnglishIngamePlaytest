monster("Overcharged Demon", {
	health = 21500, experience = 0, speed = 128,
	outfit = { look = 35 },
	race = "fire",

	retarget = { every = 2, chance = 10 },

	resists = { ice = -12, holy = -12, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 70, attack = 130 },
		{ element = "mana drain", damage = { 60, 120 }, chance = 13, range = 7, effect = "small clouds", missile = "sudden death" },
		{ element = "fire", damage = { 150, 250 }, chance = 33, range = 7, radius = 7, effect = "fire area", missile = "fire", aim = "target" },
		{ element = "drown", damage = { 350, 450 }, chance = 25, radius = 7, effect = "energy loss" },
		{ element = "energy", damage = { 210, 300 }, chance = 7, range = 1, radius = 1, effect = "energy hit", missile = "energy", aim = "target" },
		{ leaves = "fire field", chance = 14, range = 7, radius = 1, missile = "fire", aim = "target" },
		{ "demon paralyze", chance = 10, range = 7 },
		{ element = "life drain", damage = { 300, 480 }, chance = 10, length = 8, effect = "purple energy" },
	},

	armor = 40, defense = 65,
	defenses = {
		{ heals = { 150, 250 }, chance = 14, effect = "blue magic" },
		{ hastens = { by = 0.388, lasts = 4 }, chance = 10, effect = "red magic" },
	},
})
