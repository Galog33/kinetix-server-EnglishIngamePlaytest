monster("Animated Ogre Brute", {
	health = 1000, experience = 800, speed = 105,
	outfit = { look = 857 },
	corpse = 22143,

	loot = {
		{ 3031, chance = 92, count = 130 }, -- gold coin
		{ "small stone", chance = 14, count = 2 }, -- ASSUMED(15.40): the chance
		{ 3577, chance = 6.2 }, -- meat
		{ 3026, chance = 6.2, count = 3 }, -- white pearl
		{ 11447, chance = 6.2 }, -- battle stone
		{ 3598, chance = 6.2, count = 7 }, -- cookie
		{ 236, chance = 6.2, count = 3 }, -- strong health potion
		{ 22188, chance = 5.2 }, -- ogre ear stud
		{ 3030, chance = 4.2 }, -- small ruby
		{ 22193, chance = 3.2, count = 2 }, -- onyx chip
		{ 22194, chance = 3.2, count = 3 }, -- opal
		{ 3050, chance = 2.2 }, -- power ring
		{ 22189, chance = 1.2 }, -- ogre nose ring
		{ 22191, chance = 1.2 }, -- skull fetish
		{ 22171, chance = 0.8 }, -- ogre klubba
		{ 22172, chance = 0.6 }, -- ogre choppa
		{ 7428, chance = 0.5 }, -- bonebreaker
		{ 3465, chance = 0.5 }, -- pot
		{ 22192, chance = 0.3 }, -- shamanic mask
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 269 }, over_time = { condition = "fire", total = 6, every = 9 } },
		{ element = "fire", damage = { 70, 180 }, chance = 15, range = 7, missile = "poison" },
		{ drunk = 10, chance = 10, range = 7, effect = "teleport", missile = "energy" },
	},

	armor = 20, defense = 20,
	defenses = {
		{ heals = { 80, 95 }, chance = 10, effect = "blue magic" },
	},
})
