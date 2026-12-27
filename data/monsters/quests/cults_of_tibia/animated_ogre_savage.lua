monster("Animated Ogre Savage", {
	health = 1400, experience = 950, speed = 120,
	outfit = { look = 858 },
	corpse = 22147,

	loot = {
		{ 3031, chance = 92, count = 130 }, -- gold coin
		{ 3577, chance = 6.2 }, -- meat
		{ 22193, chance = 3.2, count = 2 }, -- onyx chip
		{ 22194, chance = 3.2, count = 3 }, -- opal
		{ 3598, chance = 2.2, count = 7 }, -- cookie
		{ 8016, chance = 1.2, count = 2 }, -- jalapeno pepper
		{ 9057, chance = 1.2, count = 2 }, -- small topaz
		{ 3030, chance = 1.2, count = 2 }, -- small ruby
		{ 7439, chance = 1.2 }, -- berserk potion
		{ 3078, chance = 2.2 }, -- mysterious fetish
		{ 22188, chance = 1.2 }, -- ogre ear stud
		{ 22189, chance = 1.2 }, -- ogre nose ring
		{ 22191, chance = 1.2 }, -- skull fetish
		{ 236, chance = 2.2, count = 3 }, -- strong health potion
		{ 3279, chance = 0.6 }, -- war hammer
		{ 22192, chance = 0.3 }, -- shamanic mask
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 269 }, over_time = { condition = "fire", total = 6, every = 9 } },
		{ element = "fire", damage = { 70, 180 }, chance = 15, range = 7, missile = "poison" },
	},

	armor = 20, defense = 20,
	defenses = {
		{ heals = { 80, 95 }, chance = 10, effect = "blue magic" },
	},
})
