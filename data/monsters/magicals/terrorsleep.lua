monster("Terrorsleep", {
	health = 7200, experience = 6900, speed = 180,
	outfit = { look = 587 },
	corpse = 20163,

	bestiary = {
		number = 1016, class = "magical", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Roshamuul Mines, Roshamuul Cistern.",
	},

	avoids = { "fire", "energy" },

	says = { "Aktat Roshok! Marruk!", "I will eat you in your sleep.", "I am the darkness around you..." },

	loot = {
		{ "small ruby", chance = 9.6, count = 3 },
		{ "gold coin", count = 100 },
		{ "small emerald", chance = 14 },
		{ "small amethyst", chance = 17, count = 3 },
		{ "platinum coin", count = 8 },
		{ "giant sword", chance = 0.56 },
		{ "warrior helmet", chance = 2.82 },
		{ "knight armor", chance = 4 },
		{ "white piece of cloth", chance = 4.52 },
		{ "red piece of cloth", chance = 1.13 },
		{ "great mana potion", chance = 36, count = 2 },
		{ "ultimate health potion", chance = 26 },
		{ "small topaz", chance = 17, count = 2 },
		{ "blue crystal shard", chance = 6 },
		{ "blue crystal splinter", chance = 13 },
		{ "cyan crystal fragment", chance = 17 },
		{ 20029, chance = 1.13 }, -- broken dream
		{ "trapped bad dream monster", chance = 13 },
		{ "bowl of terror sweat", chance = 18 },
	},

	resists = { physical = 15, energy = -5, earth = 100, fire = 35, ice = 5, holy = -10, death = 55 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 400 } },
		-- poison
		{ over_time = { condition = "poison", total = { 1000, 1500 }, every = 2 }, chance = 20, radius = 7, effect = "yellow rings" },
		{ element = "mana drain", damage = { 100, 300 }, chance = 10, radius = 5, effect = "red magic" },
		{ "feversleep skill reducer", chance = 7 },
		{ element = "life drain", damage = { 350, 500 }, chance = 10, length = 6, effect = "yellow energy" },
		{ element = "death", damage = { 200, 450 }, chance = 20, radius = 1, effect = "death area", missile = "sudden death", aim = "target" },
	},

	armor = 50, defense = 50,
	defenses = {
		{ heals = { 300, 500 }, chance = 15, effect = "blue magic" },
		-- { name = "invisible", interval = 2000, chance = 15, effect = CONST_ME_HITAREA },
		{ hastens = { by = 0.3, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
