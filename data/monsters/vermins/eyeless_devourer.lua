monster("Eyeless Devourer", {
	health = 10000, experience = 6000, speed = 165,
	outfit = { look = 1399 },
	corpse = 36696,

	bestiary = {
		number = 2092, class = "vermin", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Antrum of the Fallen.",
	},

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },

	loot = {
		{ "platinum coin", chance = 66.5, count = 22 },
		{ "ultimate health potion", chance = 27.75, count = 3 },
		{ "eyeless devourer maw", chance = 13.946 },
		{ "blue crystal shard", chance = 6.365, count = 3 },
		{ "green crystal shard", chance = 6.061, count = 3 },
		{ "violet crystal shard", chance = 5.918, count = 3 },
		{ "eyeless devourer legs", chance = 7.125, count = 2 },
		{ "green gem", chance = 5.985 },
		{ "eyeless devourer tongue", chance = 3.41 },
		{ "sacred tree amulet", chance = 3.03 },
		{ "crystal mace", chance = 1.748 },
		{ "glacier amulet", chance = 2.65 },
		{ "noble axe", chance = 1.748 },
		{ "warrior's axe", chance = 1.368 },
		{ "relic sword", chance = 0.836 },
		{ "giant sword", chance = 0.836 },
		{ "mercenary sword", chance = 0.608 },
		{ "war axe", chance = 1.292 },
		{ "execowtioner axe", chance = 0.608 },
		{ "ornate crossbow", chance = 0.988 },
		{ "jade hammer", chance = 1.14 },
		{ "shadow sceptre", chance = 0.38 },
		{ "metal bat", chance = 0.304 },
	},

	resists = { physical = -10, energy = 5, earth = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 400 }, effect = "blood" },
		{ element = "energy", damage = { 700, 800 }, every = 2.75, chance = 20, range = 5, effect = "energy area", missile = "energy" },
		{ element = "energy", damage = { 500, 700 }, chance = 60, radius = 3, effect = "energy area" },
		{ element = "earth", damage = { 500, 560 }, chance = 20, length = 5, effect = "green rings" },
	},

	armor = 63, defense = 63, mitigation = 1.82,
})
