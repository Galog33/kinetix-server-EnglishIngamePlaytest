monster("Bulltaur Forgepriest", {
	description = "a Bulltaur Forgepriest",
	health = 6840, experience = 6400, speed = 165,
	outfit = { look = 1719 },
	corpse = 44717,

	bestiary = {
		number = 2449, class = "humanoid", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Bulltaurs Lair",
	},

	retarget = { every = 2, chance = 10 },
	distance = 3,

	says = { "What a chance to try out my latest work!", "May the forge be with me!", "The forge-fire will cleanse you!" },

	loot = {
		{ 3035, chance = 47.169, count = 45 },
		{ 44736, chance = 14.518 },
		{ 9057, chance = 8.9, count = 3 },
		{ 44741, chance = 7.232 },
		{ 44742, chance = 3.449 },
		{ 9058, chance = 2.447 },
		{ 5944, chance = 1.502 },
		{ 3041, chance = 1.112 },
		{ 16096, chance = 1.112 },
		{ 825, chance = 0.89 },
		{ 3040, chance = 0.723 },
		{ 8074, chance = 0.668 },
		{ 32769, chance = 0.556 },
		{ 3081, chance = 0.5 },
		{ 3036, chance = 0.39 },
	},

	resists = { physical = 20, fire = 15, ice = -10, death = -10 },
	immune = { "paralysis", "invisibility", "drunkenness" },

	attacks = {
		{ "melee", damage = { 270, 300 } },
		{ "bulltaurewave", damage = { 350, 500 }, chance = 20 },
		{ "bulltaur explosion", damage = { 550, 650 }, chance = 20 },
		{ element = "energy", damage = { 280, 380 }, chance = 20, radius = 4, effect = "purple smoke", missile = "energy", aim = "target" },
		{ element = "energy", damage = { 300, 420 }, chance = 20, missile = "energy" },
		{ element = "energy", damage = { 300, 450 }, chance = 20, range = 4, radius = 3, effect = "red sound", missile = "energy", aim = "target" },
	},

	armor = 73, defense = 73, mitigation = 3.26,
})
