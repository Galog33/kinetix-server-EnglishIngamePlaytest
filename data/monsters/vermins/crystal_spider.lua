monster("Crystal Spider", {
	health = 1250, experience = 900, speed = 115,
	outfit = { look = 263 },
	race = "venom",
	corpse = 7344,
	pushes_creatures = false,

	bestiary = {
		number = 330, class = "magical", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Atop of the Formorgar Glacier and deep inside Formorgar Mines, Frost Dragon Tunnel, Ice Witch Temple, Nibelor Ice Cave, the Crystal Caves in The Inquisition Quest, Mushroom Gardens, Crystal Gardens.",
	},

	retarget = { every = 4, chance = 15 },
	prefers = { nearest = 70, weakest = 20, random = 10 },
	steady = 80,
	avoids = { "energy" },

	says = { "Screeech!" },

	loot = {
		{ 3007, chance = 1.56 }, -- crystal ring
		{ "crystal necklace", chance = 1.64 },
		{ "gold coin", count = 197 },
		{ 3053, chance = 1.48 }, -- time ring
		{ "platinum amulet", chance = 0.13 },
		{ "steel helmet", chance = 5.2 },
		{ 7441, chance = 5 }, -- ice cube
		{ "plate armor", chance = 9.993 },
		{ "knight armor", chance = 0.56 },
		{ "knight legs", chance = 0.76 },
		{ "jewelled backpack", chance = 0.08 },
		{ "spider silk", chance = 2.01 },
		{ "shard", chance = 0.74 },
		{ "sniper arrow", chance = 5.84, count = 6 },
		{ "sapphire hammer", chance = 0.14 },
		{ "crystal sword", chance = 2.49 },
		{ "strong mana potion", chance = 14.95 },
		{ "glacier mask", chance = 0.67 },
	},

	resists = { energy = -20, earth = 20, fire = 100, ice = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 250 }, over_time = { condition = "poison", total = 160, every = 4 } },
		{ slows = { by = 0.8, lasts = 15 }, chance = 15, range = 7, radius = 6, effect = "poff" },
		{ element = "ice", damage = { 50, 100 }, chance = 15, range = 7, effect = "ice area", missile = "ice" },
		{ slows = { by = 0.6, lasts = 10 }, chance = 20, range = 7, missile = "snowball" },
	},

	armor = 43, mitigation = 2.54,
	defenses = {
		{ hastens = { by = 0.25, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
