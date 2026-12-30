monster("Rotworm Queen", {
	description = "rotworm queen",
	health = 105, experience = 75, speed = 63,
	outfit = { look = 295 },
	corpse = 8119,
	reward_boss = true, pushes_creatures = false,

	boss = { number = 459, rank = "nemesis" },

	retarget = false,
	steady = 50,

	loot = {
		{ 3031, count = 47 }, -- gold coin
		{ 3492, chance = 20, count = 45 }, -- worm
		{ 8143, chance = 3.333 }, -- gland
		{ 12600, chance = 1.4 }, -- coal. ASSUMED(15.40): the chance
	},

	resists = { earth = 40, fire = -20 },

	attacks = {
		{ "melee", damage = { 5, 80 } },
	},

	armor = 10, defense = 15, mitigation = 0.92,
})
