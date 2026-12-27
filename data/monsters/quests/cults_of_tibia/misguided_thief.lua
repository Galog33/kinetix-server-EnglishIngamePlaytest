monster("Misguided Thief", {
	health = 1800, experience = 1200, speed = 130,
	outfit = { look = 684, head = 58, body = 40, legs = 60, feet = 116 },
	corpse = 26125,
	mana = 390, pushes_creatures = false,

	bestiary = {
		number = 1413, class = "human", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Misguided Camp accessible via Outlaw Camp's portal.",
	},

	retarget = { every = 4, chance = 20 },
	steady = 95,
	avoids = { "fire", "energy" },
	events = { "GlowingRubbishAmuletDeath" },

	says = { "I spotted you!", "Let me show you your destiny!", "There is no escape now, friend." },

	loot = {
		{ 3031, count = 80 }, -- gold coin
		{ 237, chance = 9.66 }, -- strong mana potion
		{ 3039, chance = 5.68 }, -- red gem
		{ 3582, chance = 58.52 }, -- ham
		{ 236, chance = 5.68 }, -- strong health potion
		{ 3577, chance = 47.16 }, -- meat
		{ 3037, chance = 6.25 }, -- yellow gem
		{ 25296, chance = 6.25 }, -- rubbish amulet
		{ 16124, chance = 0.57 }, -- blue crystal splinter
	},

	resists = { physical = -1, earth = -1, ice = -1, holy = 1 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 225 } },
		{ element = "fire", damage = { 100, 150 }, chance = 20, range = 7, missile = "fire" },
	},

	armor = 35, defense = 35,
	defenses = {
		{ heals = { 200, 450 }, every = 1, chance = 20, effect = "blue magic" },
	},
})
