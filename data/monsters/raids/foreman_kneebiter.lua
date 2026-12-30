monster("Foreman Kneebiter", {
	description = "Foreman Kneebiter",
	health = 570, experience = 445, speed = 100,
	outfit = { look = 70 },
	corpse = 6013,
	pushes_creatures = false,

	boss = { number = 424, rank = "nemesis" },

	retarget = { every = 5, chance = 8 },
	avoids = { "fire", "energy", "poison" },

	shouts = { "By Durin's beard!" },

	loot = {
		{ 3031, chance = 90, count = 100 }, -- gold coin
		{ 3413, chance = 6.666 }, -- battle shield
		{ "scale armor", chance = 5.5 }, -- ASSUMED(15.40): the chance
		{ "battle hammer", chance = 5 }, -- ASSUMED(15.40): the chance
		{ "steel helmet", chance = 3.8 }, -- ASSUMED(15.40): the chance
		{ 5880, chance = 2.5, count = 2 }, -- iron ore
		{ 3092, chance = 1.6 }, -- axe ring. ASSUMED(15.40): the chance
	},

	resists = { physical = 20, earth = 90, fire = -5, death = -5 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 60, 200 } },
	},

	armor = 15, defense = 22,
})
