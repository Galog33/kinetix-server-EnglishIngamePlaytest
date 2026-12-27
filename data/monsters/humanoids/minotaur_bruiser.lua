monster("Minotaur Bruiser", {
	health = 100, experience = 50, speed = 84,
	outfit = { look = 25 },
	corpse = 5969,
	mana = 330, summonable = true, convinceable = true, illusionable = true, pushable = true, pushes_items = false, pushes_creatures = false,

	retarget = false,
	prefers = { nearest = 100 },
	events = { "MorrisMinotaurDeath" },

	loot = {
		{ 3031, chance = 65.7, count = 15 }, -- gold coin
		{ 3410, chance = 20 }, -- plate shield
		{ 3286, chance = 12.9 }, -- mace
		{ 3358, chance = 10 }, -- chain armor
		{ 3354, chance = 7.8 }, -- brass helmet
		{ 3264, chance = 5 }, -- sword
		{ 3577, chance = 5 }, -- meat
		{ 3274, chance = 4 }, -- axe
		{ 11472, chance = 2, count = 2 }, -- minotaur horn
		{ 5878, chance = 0.98 }, -- minotaur leather
		{ 3457, chance = 0.31 }, -- shovel
	},

	resists = { fire = 20 },

	attacks = {
		{ "melee", damage = { 0, 45 } },
	},

	armor = 11, defense = 15, mitigation = 0.18,
})
