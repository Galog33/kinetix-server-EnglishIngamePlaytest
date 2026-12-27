monster("Dragon Servant", {
	health = 1900, experience = 2100, speed = 100,
	outfit = { look = 39 },
	corpse = 5984,

	retarget = { every = 2, chance = 5 },
	flees_below = 300,

	resists = { fire = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 100, 200 }, chance = 20 },
		{ element = "fire", damage = { 100, 200 }, chance = 17, range = 7, radius = 4, effect = "fire area", missile = "fire", aim = "target" }, -- great fireball
		{ element = "fire", damage = { 150, 250 }, chance = 17, length = 8, spread = 3, effect = "fire area" }, -- fire wave
		{ leaves = "fire field", chance = 10, range = 7, radius = 3, missile = "fire", aim = "target" },
	},

	armor = 32, defense = 48, mitigation = 1.29,
	defenses = {
		{ heals = { 55, 95 }, chance = 25, effect = "blue magic" },
	},
})
