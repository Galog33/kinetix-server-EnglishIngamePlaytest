monster("Snake God Essence", {
	description = "Snake God Essence",
	health = 65000, experience = 7410, speed = 150,
	outfit = { look = 356 },
	light = { level = 4, color = 24 },
	reward_boss = true,

	retarget = { every = 2, chance = 10 },
	events = { "ZalamonDeath" },

	shouts = { "AHHH ZHE POWER...", "ZHE TIME OF ZHE SNAKE HAZ COME!" },

	resists = { physical = 10, energy = -10, earth = 100, fire = -10, ice = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 600 } },
		{ element = "life drain", damage = { 0, 300 }, chance = 40, length = 8, spread = 3, effect = "red magic" },
		{ element = "earth", damage = { 150, 270 }, chance = 50, radius = 6, effect = "green magic" },
	},

	armor = 70, defense = 65,
	defenses = {
		{ heals = { 150, 450 }, chance = 25, effect = "blue magic" },
	},
})
