monster("The Snapper", {
	description = "The Snapper",
	health = 300, experience = 150, speed = 120,
	outfit = { look = 119 },
	corpse = 6046,
	reward_boss = true,

	retarget = { every = 5, chance = 8 },
	flees_below = 30,

	loot = {
		{ 3031, count = 178 }, -- gold coin
		{ 266, chance = 80, count = 5 }, -- health potion
		{ 3032, chance = 75, count = 4 }, -- small emerald
		{ 3557, chance = 44 }, -- plate legs
		{ 3357, chance = 39.8 }, -- plate armor
		{ 3556, chance = 6 }, -- crocodile boots
		{ 3052, chance = 2.2 }, -- life ring. ASSUMED(15.40): the chance
		{ 3370, chance = 0.4 }, -- knight armor
	},

	resists = { physical = -5, energy = -5, earth = 15, fire = -10, ice = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 60 } },
	},

	armor = 13, defense = 5, mitigation = 0.45,
})
