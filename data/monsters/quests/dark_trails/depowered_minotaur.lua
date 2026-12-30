monster("Depowered Minotaur", {
	health = 1500, experience = 1100, speed = 106,
	outfit = { look = 25 },
	corpse = 5969,
	pushes_creatures = false,

	retarget = false,
	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },

	says = { "I want my power back!" },

	loot = {
		{ 3031, count = 82 }, -- gold coin
		{ 3035, count = 4 }, -- platinum coin
		{ 3029, chance = 25 }, -- small sapphire
		{ 11472, chance = 15 }, -- minotaur horn
		{ 236, chance = 10.1 }, -- strong health potion
		{ 5878, chance = 9.95 }, -- minotaur leather
		{ "strong mana potion", chance = 9.59, count = 3 },
		{ "meat", chance = 6.59 },
		{ "small ruby", chance = 5.88 },
		{ "small emerald", chance = 4.68 },
		{ "small diamond", chance = 4.56 },
		{ "mooh'tah plate", chance = 1.32 },
		{ "cowtana", chance = 0.959 },
		{ 3093, chance = 0.839 }, -- club ring
		{ 7401, chance = 0.48 }, -- minotaur trophy
		{ "red piece of cloth", chance = 0.48 },
		{ "spiked squelcher", chance = 0.36 },
	},

	resists = { fire = 20, holy = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 80, attack = 45 },
		{ "melee", damage = { 0, 200 } },
	},

	armor = 15, defense = 15, mitigation = 1.74,
})
