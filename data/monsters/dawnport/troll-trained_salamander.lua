monster("Troll-Trained Salamander", {
	health = 70, experience = 23, speed = 56,
	outfit = { look = 529 },
	corpse = 17427,
	pushable = true, pushes_items = false, pushes_creatures = false,

	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },

	loot = {
		{ 3274, chance = 5.08 }, -- axe
		{ 3337, chance = 4.63 }, -- bone club
		{ 21470, chance = 17.65, count = 5 }, -- simple arrow
		{ 3031, count = 11 }, -- gold coin
		{ 3352, chance = 6.3 }, -- chain helmet
		{ 266, chance = 1.52 }, -- health potion
		{ 17457, chance = 34.41, count = 5 }, -- insectoid eggs
		{ 3577, chance = 9.94 }, -- meat
		{ 3448, chance = 2.97, count = 2 }, -- poison arrow
		{ 3294, chance = 4.47 }, -- short sword
		{ 3457, chance = 5.08 }, -- shovel
		{ 3376, chance = 4.07 }, -- studded helmet
	},

	resists = { fire = 15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 10, attack = 11, over_time = { condition = "poison", total = 5, every = 4 } },
		{ element = "earth", damage = { 4, 6 }, chance = 11, range = 5, effect = "poison hit", missile = "small earth" },
	},

	armor = 1, mitigation = 0.24,
})
