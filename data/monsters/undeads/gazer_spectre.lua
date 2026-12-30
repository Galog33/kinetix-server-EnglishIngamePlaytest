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
		{ "small diamond", chance = 17.7 },
		{ "brown crystal splinter", chance = 14.2 },
		{ "small sapphire", chance = 14 },
		{ 3039, chance = 13 }, -- red gem
		{ "red crystal fragment", chance = 8.5 },
		{ "small enchanted ruby", chance = 7.5 },
		{ "yellow gem", chance = 5.76 },
		{ 29299, chance = 4.67 }, -- golden idol of tukh
		{ "wand of draconia", chance = 3.5 },
		{ "wand of inferno", chance = 2.87 },
		{ "magma coat", chance = 2.11 },
		{ 30084, chance = 1.93 }, -- red ectoplasm
		{ "small enchanted emerald", chance = 1.8, count = 3 },
		{ "onyx chip", chance = 1.52, count = 2 },
		{ "prismatic quartz", chance = 1.5 },
		{ "hexagonal ruby", chance = 1.07 },
		{ "stone skin amulet", chance = 0.0014 }, -- ASSUMED(15.40): the chance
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

	armor = 68, defense = 78, mitigation = 3.22,
	defenses = {
		{ heals = { 150, 200 }, chance = 30, effect = "blue magic" },
	},
})
