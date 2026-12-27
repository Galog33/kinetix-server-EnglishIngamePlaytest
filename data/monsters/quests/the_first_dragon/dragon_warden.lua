monster("Dragon Warden", {
	health = 2800, experience = 4600, speed = 160,
	outfit = { look = 947, head = 5, body = 5, legs = 8, feet = 8 },
	corpse = 25186,

	retarget = { every = 2, chance = 5 },
	prefers = {},
	flees_below = 366,
	avoids = { "fire", "energy" },

	resists = { fire = 95 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 80, attack = 80 },
		{ element = "fire", damage = { 150, 230 }, chance = 17, length = 8, spread = 3, effect = "fire area" },
	},

	armor = 45, defense = 35,
	defenses = {
		{ heals = { 70, 300 }, chance = 9, effect = "blue magic" },
	},
})
