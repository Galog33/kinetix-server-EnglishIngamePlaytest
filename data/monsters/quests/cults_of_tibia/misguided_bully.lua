monster("Misguided Bully", {
	health = 2000, experience = 1200, speed = 90,
	outfit = { look = 159, head = 58, body = 21, legs = 41, feet = 76 },
	corpse = 26125,
	pushes_creatures = false,

	bestiary = {
		number = 1412, class = "humanoid", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Misguided Camp accessible via Outlaw Camp's portal.",
	},

	retarget = { every = 4, chance = 20 },
	steady = 95,
	events = { "GlowingRubbishAmuletDeath" },

	says = { "Found one!", "You shall be guided.", "Fortune brought you here, now let us lead you." },

	loot = {
		{ 3031, count = 153 }, -- gold coin
		{ 25296, chance = 5.61 }, -- rubbish amulet
		{ 9058, chance = 4.93 }, -- gold ingot
		{ 3041, chance = 4.63 }, -- blue gem
	},

	resists = { physical = 20, earth = 30, ice = 10, holy = -30 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 320 } },
		{ element = "physical", damage = { 180, 230 }, chance = 20, range = 7, missile = "spear" },
	},

	armor = 30, defense = 35, mitigation = 1.32,
	defenses = {
		{ "heal monster", chance = 20 },
	},
})
