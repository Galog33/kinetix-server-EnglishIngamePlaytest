monster("Insane Siren", {
	health = 6500, experience = 6000, speed = 210,
	outfit = { look = 1136, head = 72, body = 94, legs = 79, feet = 4, addons = 3 },
	corpse = 30133,

	bestiary = {
		number = 1735, class = "humanoid", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Court of Summer.",
	},

	says = { "Dream or nightmare?" },

	loot = {
		{ "platinum coin", count = 12 },
		{ "ultimate health potion", chance = 14.97 },
		{ "miraculum", chance = 13.09 },
		{ "dream essence egg", chance = 11.98 },
		{ "wand of draconia", chance = 7.7, count = 2 },
		{ "holy orchid", chance = 5.65 },
		{ "magma amulet", chance = 5.13 },
		{ "wand of inferno", chance = 4.36 },
		{ "fire axe", chance = 3.59 },
		{ "magma coat", chance = 3.34 },
		{ "wand of dragonbreath", chance = 2.65 },
		{ "sun fruit", chance = 2.57 },
		{ "magma legs", chance = 1.2 },
		{ "magma monocle", chance = 0.26 },
	},

	resists = { physical = -10, fire = 55, ice = -20, holy = 25 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 450 } },
		{ element = "fire", damage = { 100, 300 }, every = 2.3, chance = 17, length = 3, effect = "fire area" },
		{ element = "fire", damage = { 100, 300 }, every = 2.6, chance = 15, radius = 1, effect = "fire area" },
		{ element = "fire", damage = { 250, 300 }, every = 2.9, chance = 17, range = 7, missile = "fire" },
		{ element = "life drain", damage = { 100, 300 }, every = 3.2, chance = 15, radius = 3, effect = "explosion hit", aim = "target" },
		{ element = "fire", damage = { 150, 300 }, every = 3.5, chance = 17, range = 6, effect = "fire attack" },
		{ element = "fire", damage = { 100, 300 }, every = 3.8, chance = 17, range = 6, radius = 2, effect = "fire area", aim = "target" },
		{ "sparks chain", damage = { 100, 200 }, every = 4.1, chance = 17, range = 3 },
	},

	armor = 76, defense = 20, mitigation = 3.36,
})
