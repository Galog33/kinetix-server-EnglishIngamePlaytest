monster("The Voice of Ruin", {
	description = "The Voice of Ruin",
	health = 5500, experience = 3500, speed = 230,
	outfit = { look = 344 },
	corpse = 10371,
	reward_boss = true, pushes_creatures = false,

	boss = { number = 636, rank = "nemesis" },

	retarget = { every = 4, chance = 40 },
	flees_below = 50, steady = 80,

	loot = {
		{ 3031, chance = 33, count = 100 }, -- gold coin
		{ 3031, chance = 32, count = 100 }, -- gold coin
		{ 3031, chance = 32, count = 36 }, -- gold coin
		{ 10409, chance = 5.8 }, -- corrupted flag
		{ 10410, chance = 3.8 }, -- cursed shoulder spikes
		{ 9058, chance = 3.8 }, -- gold ingot
		{ 10408, chance = 3.8 }, -- spiked iron ball
		{ 10386, chance = 3.8 }, -- zaoan shoes
		{ 3035, chance = 2.92, count = 5 }, -- platinum coin
		{ "zaoan helmet", chance = 0.4 }, -- ASSUMED(15.40): the chance
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 80, attack = 100 },
		-- poison
		{ over_time = { condition = "poison", total = { 440, 820 }, every = 2 }, chance = 15, length = 3, spread = 2, effect = "poison area" },
		{ element = "earth", damage = { 290, 540 }, chance = 15, radius = 3, effect = "poison hit" },
		{ element = "earth", damage = { 190, 480 }, chance = 10, length = 8, spread = 3, effect = "green rings" },
	},

	armor = 45, defense = 45, mitigation = 2.96,
	defenses = {
		{ heals = { 475, 625 }, chance = 10, effect = "green magic" },
	},
})
