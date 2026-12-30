monster("Ogre Brute", {
	health = 1000, experience = 800, speed = 102,
	outfit = { look = 857 },
	corpse = 22143,

	bestiary = {
		number = 1161, class = "giant", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Krailos Steppe.",
	},

	avoids = { "fire", "energy" },

	says = { "You so juicy!", "Smash you face in!!!", "You stop! You lunch!" },

	loot = {
		{ 3031, chance = 92, count = 130 }, -- gold coin
		{ 22188, chance = 18.7 }, -- ogre ear stud
		{ 3577, chance = 15.1, count = 2 }, -- meat
		{ 22189, chance = 14.7 }, -- ogre nose ring
		{ 236, chance = 12.4 }, -- strong health potion
		{ "small stone", chance = 4.98, count = 5 },
		{ 11447, chance = 4.63 }, -- battle stone
		{ 3598, chance = 3.88, count = 5 }, -- cookie
		{ 22191, chance = 3.25 }, -- skull fetish
		{ 3093, chance = 2.37 }, -- club ring
		{ 3030, chance = 2.34, count = 2 }, -- small ruby
		{ 3026, chance = 2.21 }, -- white pearl
		{ 22193, chance = 2.01, count = 2 }, -- onyx chip
		{ 3050, chance = 1.61 }, -- power ring
		{ 22194, chance = 1.58, count = 2 }, -- opal
		{ 22171, chance = 0.8 }, -- ogre klubba
		{ 3465, chance = 0.5 }, -- pot
		{ 22192, chance = 0.3 }, -- shamanic mask
		{ "rusted helmet", chance = 0.22 },
		{ "ancient stone", chance = 0.192 },
		{ 7428, chance = 0.1 }, -- bonebreaker
		{ "butcher's axe", chance = 0.00835 },
	},

	resists = { physical = 20, energy = -10, earth = 100, fire = 20, ice = 20, holy = 20, death = 10 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 269 }, over_time = { condition = "fire", total = 6, every = 9 } },
		{ element = "fire", damage = { 70, 180 }, chance = 15, range = 7, missile = "poison" },
		{ drunk = 10, chance = 10, range = 7, effect = "teleport", missile = "energy" },
	},

	armor = 41, defense = 20, mitigation = 1.87,
	defenses = {
		{ heals = { 80, 95 }, chance = 10, effect = "blue magic" },
	},
})
