monster("Gazer Spectre", {
	health = 4500, experience = 4200, speed = 195,
	outfit = { look = 1122, head = 94, body = 21, legs = 77, feet = 78 },
	corpse = 30167,

	bestiary = {
		number = 1725, class = "undead", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Haunted Temple, Buried Cathedral",
	},

	retarget = false,

	says = { "Deathhh... is... a.... doooor!!", "Tiiimeee... is... a... windowww!" },

	loot = {
		{ "platinum coin", count = 5 },
		{ "brown crystal splinter", chance = 0.9 },
		{ "red crystal fragment", chance = 8.5 },
		{ "small enchanted ruby", chance = 7.5 },
		{ "small diamond", chance = 6 },
		{ "small sapphire", chance = 5 },
		{ 3039, chance = 4 }, -- red gem
		{ "yellow gem", chance = 3 },
		{ 29299, chance = 1.1 }, -- golden idol of tukh
		{ "wand of draconia", chance = 3.5 },
		{ "wand of inferno", chance = 1.1 },
		{ 30084, chance = 0.7 }, -- red ectoplasm
		{ "magma coat", chance = 0.9 },
		{ "prismatic quartz", chance = 1.5 },
		{ "small enchanted emerald", chance = 0.8 },
		{ "onyx chip", chance = 0.77 },
		{ "hexagonal ruby", chance = 0.5 },
	},

	resists = { physical = 85, fire = 70, ice = -30 },
	reflects = { fire = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 450 } },
		{ element = "fire", damage = { 200, 350 }, every = 2.5, chance = 35, range = 7, missile = "fire" },
		{ element = "fire", damage = { 200, 450 }, every = 3, chance = 35, range = 5, radius = 5, effect = "fire attack", aim = "target" },
		{ element = "life drain", damage = { 300, 400 }, every = 3.7, chance = 25, range = 7, effect = "yellow energy", missile = "energy ball" },
	},

	armor = 68, defense = 78, mitigation = 2.02,
	defenses = {
		{ heals = { 150, 200 }, chance = 30, effect = "blue magic" },
	},
})
