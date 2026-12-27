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
		{ 11472 }, -- minotaur horn
		{ 3035, count = 4 }, -- platinum coin
		{ 236, chance = 25 }, -- strong health potion
		{ 5878, chance = 25 }, -- minotaur leather
		{ 3029, chance = 25 }, -- small sapphire
	},

	resists = { fire = 20, holy = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 80, attack = 45 },
		{ "melee", damage = { 0, 200 } },
	},

	armor = 15, defense = 15, mitigation = 1.09,
})
