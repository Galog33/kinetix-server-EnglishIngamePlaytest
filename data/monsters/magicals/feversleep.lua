monster("Feversleep", {
	health = 5900, experience = 5060, speed = 180,
	outfit = { look = 593 },
	corpse = 20163,

	bestiary = {
		number = 1021, class = "magical", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Roshamuul Mines, Roshamuul Cistern.",
	},

	loot = {
		{ "gold coin", count = 100 },
		{ "platinum coin", count = 9 },
		{ "great mana potion", chance = 40, count = 2 },
		{ "ultimate health potion", chance = 18 },
		{ "cyan crystal fragment", chance = 18 },
		{ "small topaz", chance = 16, count = 3 },
		{ "small amethyst", chance = 15.7, count = 3 },
		{ "bowl of terror sweat", chance = 14 },
		{ "trapped bad dream monster", chance = 13.4 },
		{ "blue crystal splinter", chance = 13 },
		{ "small ruby", chance = 12.6, count = 3 },
		{ "small emerald", chance = 11, count = 3 },
		{ "blue crystal shard", chance = 11 },
		{ "blue robe", chance = 1.5 },
		{ "cluster of solace", chance = 0.734 },
	},

	resists = { physical = 15, energy = -5, earth = 100, fire = 35, ice = 5, holy = -10, death = 55 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 450 } },
		-- poison
		{ over_time = { condition = "poison", total = { 800, 1000 }, every = 2 }, chance = 20, radius = 7, effect = "yellow rings" },
		-- { name = "combat", interval = 2000, chance = 10, type = COMBAT_MANADRAIN, minDamage = -70, maxDamage = -100, radius = 5, effect = CONST_ME_MAGIC_RED, target = false },
		-- { name = "feversleep skill reducer", interval = 2000, chance = 10, target = false },
		{ element = "life drain", damage = { 250, 300 }, chance = 10, length = 6, effect = "yellow energy" },
		{ element = "death", damage = { 150, 300 }, chance = 15, radius = 1, effect = "death area", missile = "sudden death", aim = "target" },
	},

	armor = 73, defense = 45, mitigation = 1.74,
	defenses = {
		{ heals = { 225, 350 }, chance = 20, effect = "blue magic" },
		{ invisible = 10, chance = 8, effect = "hit area" },
	},
})
