monster("Sister Hetai", {
	description = "Sister Hetai",
	health = 25000, experience = 20500, speed = 115,
	outfit = { look = 1199, head = 114, body = 19, legs = 94, feet = 78 },
	corpse = 31419,

	boss = { number = 2104, rank = "archfoe" },

	prefers = { nearest = 100 },
	steady = 70,

	loot = {
		{ "dagger", chance = 5.052 },
		{ "crystal coin", chance = 4.323 },
		{ "sacred tree amulet", chance = 0.781 },
		{ "gold ingot", chance = 0.677 },
		{ "lightning headband", chance = 0.469 },
		{ "underworld rod", chance = 0.469 },
		{ "violet gem", chance = 0.469 },
		{ "wand of cosmic energy", chance = 0.469 },
		{ "onyx chip", chance = 0.417 },
		{ "rainbow quartz", chance = 0.417 },
		{ "small diamond", chance = 0.417 },
		{ "wand of inferno", chance = 0.417 },
		{ "knight armor", chance = 0.365 },
		{ "lightning pendant", chance = 0.365 },
		{ "small emerald", chance = 0.365 },
		{ "focus cape", chance = 0.313 },
		{ "magma coat", chance = 0.313 },
		{ 3098, chance = 0.313 }, -- ring of healing
		{ "wand of starstorm", chance = 0.313 },
		{ "magma boots", chance = 0.26 },
		{ "metal spats", chance = 0.26 },
		{ "warrior's shield", chance = 0.26 },
		{ 3097, chance = 0.208 }, -- dwarven ring
		{ "golden mask", chance = 0.208 },
		{ "terra hood", chance = 0.208 },
		{ "eye-embroidered veil", chance = 0.156 },
		{ 23531, chance = 0.156 }, -- ring of green plasma
		{ "terra boots", chance = 0.156 },
		{ "yellow gem", chance = 0.156 },
		{ "lightning legs", chance = 0.104 },
		{ "sea horse figurine", chance = 0.104 },
		{ "tagralt-inlaid scabbard", chance = 0.052 },
	},

	resists = { physical = 5, energy = 15, fire = 10, ice = -25 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 270, 500 } },
		{ "targetfirering", damage = { 500, 650 }, chance = 40 },
		{ element = "fire", damage = { 350, 500 }, chance = 70, radius = 2, effect = "explosion hit", missile = "fire", aim = "target" },
		{ element = "energy", damage = { 500, 750 }, chance = 30, radius = 4, effect = "energy area" },
	},

	armor = 82, defense = 60,
})
