monster("Lavafungus", {
	health = 7200, experience = 6200, speed = 115,
	outfit = { look = 1405 },
	corpse = 36764,
	light = { level = 3, color = 192 },

	bestiary = {
		number = 2095, class = "plant", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Grotto of the Lost.",
	},

	prefers = { nearest = 100 },
	steady = 70,

	says = { "*squaaaaash*", "Grahahuaa!" },

	loot = {
		{ "platinum coin", chance = 100, count = 22 },
		{ "terra rod", chance = 28.6 },
		{ "lavafungus ring", chance = 15.8 },
		{ 3039, chance = 8.138 }, -- red gem
		{ "green gem", chance = 8.138 },
		{ "blue crystal shard", chance = 7.81 },
		{ "hailstorm rod", chance = 4.069 },
		{ "violet gem", chance = 4.069 },
		{ "wand of inferno", chance = 4.069 },
		{ "lavafungus head", chance = 4.069 },
		{ "cyan crystal fragment", chance = 4.069 },
		{ "red crystal fragment", chance = 4.069 },
		{ "onyx chip", chance = 4.069 },
		{ "green crystal fragment", chance = 3.26 },
		{ "violet crystal shard", chance = 3.194 },
		{ "metal spats", chance = 2.87 },
		{ "rainbow quartz", chance = 2.47 },
		{ "spellbook of warding", chance = 2.188 },
		{ "yellow gem", chance = 2.039 },
		{ "magma amulet", chance = 2.039 },
		{ "focus cape", chance = 2.039 },
		{ "wand of starstorm", chance = 2.039 },
		{ 3097, chance = 2.039 }, -- dwarven ring
		{ "crystal mace", chance = 1.488 },
	},

	resists = { fire = 10, ice = -20, death = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 810 } },
		{ element = "death", damage = { 560, 650 }, chance = 50, length = 6, effect = "death area" },
		{ element = "fire", damage = { 490, 720 }, every = 2.75, chance = 40, range = 5, missile = "fire" },
		{ element = "death", damage = { 720, 810 }, every = 2.75, chance = 30, range = 5, effect = "death area", missile = "sudden death" },
		{ "lavafungus ring", damage = { 450, 610 }, chance = 20 },
		{ "lavafungus x wave", damage = { 640, 730 }, chance = 10 },
	},

	armor = 70, defense = 70, mitigation = 2.54,
	defenses = {
		{ heals = { 270, 530 }, chance = 15, effect = "blue magic" },
	},
})
