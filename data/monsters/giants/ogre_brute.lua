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
		{ 3577, chance = 6.2 }, -- meat
		{ 3030, chance = 4.2 }, -- small ruby
		{ 3026, chance = 6.2, count = 3 }, -- white pearl
		{ 11447, chance = 6.2 }, -- battle stone
		{ 3598, chance = 6.2, count = 7 }, -- cookie
		{ 22188, chance = 5.2 }, -- ogre ear stud
		{ 22189, chance = 1.2 }, -- ogre nose ring
		{ 22193, chance = 3.2, count = 2 }, -- onyx chip
		{ 22194, chance = 3.2, count = 3 }, -- opal
		{ 3050, chance = 2.2 }, -- power ring
		{ 22191, chance = 1.2 }, -- skull fetish
		{ 236, chance = 6.2, count = 3 }, -- strong health potion
		{ 7428, chance = 0.5 }, -- bonebreaker
		{ 22171, chance = 0.8 }, -- ogre klubba
		{ 3465, chance = 0.5 }, -- pot
		{ "rusted helmet", chance = 0.22 },
		{ 22192, chance = 0.3 }, -- shamanic mask
	},

	resists = { physical = 20, energy = -10, earth = 100, fire = 20, ice = 20, holy = 20, death = 10 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 269 }, over_time = { condition = "fire", total = 6, every = 9 } },
		{ element = "fire", damage = { 70, 180 }, chance = 15, range = 7, missile = "poison" },
		{ drunk = 10, chance = 10, range = 7, effect = "teleport", missile = "energy" },
	},

	armor = 41, defense = 20, mitigation = 1.18,
	defenses = {
		{ heals = { 80, 95 }, chance = 10, effect = "blue magic" },
	},
})
