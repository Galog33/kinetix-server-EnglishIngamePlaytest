monster("Captain Jones", {
	description = "Captain Jones",
	health = 555, experience = 620, speed = 85,
	outfit = { look = 196 },
	race = "undead",
	corpse = 5565,
	reward_boss = true,

	boss = { number = 430, rank = "nemesis" },

	says = { "Join my crew ... forever.", "You are lost!" },

	loot = {
		{ 3031, count = 150 }, -- gold coin
		{ 3049, chance = 33 }, -- stealth ring
		{ 3382, chance = 5.07 }, -- crown legs
		{ 8043, chance = 3.07 }, -- focus cape
		{ 3566, chance = 1.11 }, -- red robe
		{ 3271, chance = 1.11 }, -- spike sword
	},

	resists = { physical = 100, energy = 10, earth = 100, fire = 10, ice = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 95 }, over_time = { condition = "poison", total = 2, every = 4 } },
		{ element = "life drain", damage = { 30, 80 }, chance = 15, radius = 1, effect = "red magic" },
		{ element = "death", damage = { 130, 150 }, chance = 10, range = 1, radius = 1, effect = "small clouds", missile = "death", aim = "target" },
		{ becomes = { monster = "Skeleton", lasts = 4 }, chance = 5, range = 3, missile = "explosion", aim = "target" },
	},

	mitigation = 1.58,
	defenses = {
		{ heals = { 40, 70 }, chance = 5, effect = "blue magic" },
	},
})
