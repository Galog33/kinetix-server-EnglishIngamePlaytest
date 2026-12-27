monster("Marsh Stalker", {
	health = 100, experience = 50, speed = 75,
	outfit = { look = 530 },
	corpse = 17428,

	bestiary = {
		number = 914, class = "bird", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Venore swamp surface, Venore Salamander Cave, Dryad Gardens.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 10,
	avoids = { "fire", "energy", "poison" },

	says = { "Rrrawk! Rrrrawk!" },

	loot = {
		{ "gold coin", chance = 64.09, count = 23 },
		{ "meat", chance = 19.95, count = 2 },
		{ 3578, chance = 20.32, count = 2 }, -- fish
		{ "worm", chance = 14.73, count = 2 },
		{ "marsh stalker feather", chance = 8.65 },
		{ "longsword", chance = 7.56 },
		{ "marsh stalker beak", chance = 6.08 },
		{ 3003, chance = 4.83 }, -- rope
		{ "seeds", chance = 0.11 },
	},

	resists = { earth = -5, ice = 5 },

	attacks = {
		{ "melee", damage = { 0, 10 } },
		{ element = "physical", damage = { 0, 8 }, chance = 20, range = 7, radius = 1, effect = "explosion", missile = "explosion", aim = "target" },
	},

	armor = 3, defense = 3, mitigation = 0.23,
})
