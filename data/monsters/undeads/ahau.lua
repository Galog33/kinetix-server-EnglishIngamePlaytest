monster("Ahau", {
	description = "Ahau",
	health = 9000, experience = 17500, speed = 350,
	outfit = { look = 1591 },
	corpse = 42069,
	reward_boss = true,

	boss = { number = 2346, rank = "archfoe" },

	retarget = false,

	says = { "Awrrrgh!", "Hwaaarrrh!!!", "Wraaahgh?!" },
	shouts = { "WAAAHNGH!!!", "IKSPUTUTU!!", "AAAAAH!!" },

	loot = {
		{ "gold coin", count = 100 },
		{ "rotten feather", chance = 50 },
		{ "great health potion", chance = 40, count = 5 },
		{ "great mana potion", chance = 34.04, count = 5 },
		{ "ritual tooth", chance = 32.98 },
		{ "great spirit potion", chance = 25.53 },
		{ "bar of gold", chance = 19.2, count = 2 },
		{ "gold-brocaded cloth", chance = 14.3 },
		{ "diamond", chance = 5.32, count = 8 },
		{ "amber", chance = 5.32 },
		{ 23533, chance = 3.5 }, --ring of red plasma
		{ 23531, chance = 3.5 }, --ring of green plasma
		{ 23529, chance = 3.5 }, --ring of blue plasma
		{ 23544, chance = 3.5 }, --collar of red plasma
		{ 23542, chance = 3.5 }, --collar of blue plasma
		{ 23543, chance = 3.5 }, --collar of green plasma
		{ "amber with a bug", chance = 3.19 },
		{ "the living idol of tukh", chance = 1.65 },
		{ "broken iks headpiece", chance = 1 },
		{ "broken macuahuitl", chance = 1 },
		{ "broken iks faulds", chance = 1 },
		{ "broken iks cuirass", chance = 1 },
		{ "broken iks sandals", chance = 0.235 },
	},

	resists = { energy = 5, earth = 100, fire = 5, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 456 }, every = 1.7, effect = "avatar" },
		{ element = "earth", damage = { 350, 422 }, chance = 20, range = 1, effect = "green smoke" },
		{ element = "fire", damage = { 400, 500 }, chance = 40, length = 5, effect = "slash" },
		{ element = "earth", damage = { 415, 570 }, chance = 30, radius = 2, effect = "stone storm" },
		{ "boulder ring", damage = { 460, 500 }, chance = 20 },
	},

	defense = 64,
})
