monster("Minotaur Hunter", {
	health = 1400, experience = 1700, speed = 115,
	outfit = { look = 612 },
	corpse = 21095,

	bestiary = {
		number = 1052, class = "humanoid", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Oramond/Southern Plains, Minotaur Hills, Oramond Dungeon (depending on Magistrate votes), Underground Glooth Factory.",
	},

	retarget = { every = 2, chance = 11 },
	prefers = { nearest = 100 },
	distance = 4, flees_below = 300,
	avoids = { "fire", "energy", "poison" },

	says = {
		"You are marked for death!",
		"This time the prey is you!",
		"You are hunted!",
		"You'll make a fine trophy!",
		"Bullseye!",
	},

	loot = {
		{ 3031, chance = 99.5, count = 199 }, -- gold coin
		{ 3035, chance = 33.89, count = 3 }, -- platinum coin
		{ 3347, chance = 14.88, count = 5 }, -- hunting spear
		{ 3147, chance = 13.6, count = 2 }, -- blank rune
		{ 7378, chance = 11.41, count = 5 }, -- royal spear
		{ 237, chance = 10.62, count = 2 }, -- strong mana potion
		{ 236, chance = 10.35, count = 2 }, -- strong health potion
		{ 5944, chance = 7.43 }, -- soul orb
		{ 5878, chance = 5.03 }, -- minotaur leather
		{ 11472, chance = 4.72, count = 2 }, -- minotaur horn
		{ 3030, chance = 2.64, count = 3 }, -- small ruby
		{ 3033, chance = 2.58, count = 3 }, -- small amethyst
		{ 3049, chance = 2.22 }, -- stealth ring
		{ 5912, chance = 1.67 }, -- blue piece of cloth
		{ 5910, chance = 1.42 }, -- green piece of cloth
		{ 5911, chance = 1.36 }, -- red piece of cloth
		{ 21175, chance = 0.64 }, -- mino shield
		{ 3039, chance = 0.523 }, -- red gem
		{ 3037, chance = 0.47 }, -- yellow gem
		{ 7401, chance = 0.19 }, -- minotaur trophy
		{ 21166, chance = 0.108 }, -- mooh'tah plate
	},

	resists = { fire = 10, ice = -5, holy = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 50, attack = 50 },
		{ element = "physical", damage = { 0, 150 }, chance = 22, range = 7, effect = "explosion", missile = "spear" },
		-- bleed
		{ over_time = { condition = "bleeding", total = { 300, 400 }, every = 2 }, chance = 40, range = 7, radius = 3, effect = "hit area", missile = "throwing knife", aim = "target" },
		{ element = "fire", damage = { 160, 260 }, chance = 15, range = 7, radius = 2, effect = "explosion hit", missile = "burst arrow", aim = "target" },
		{ element = "life drain", damage = { 35, 150 }, chance = 14, radius = 4, effect = "explosion" },
	},

	armor = 36, defense = 30, mitigation = 2.71,
	defenses = {
		{ heals = { 95, 180 }, chance = 7, effect = "blue magic" },
		{ hastens = { by = 0.52, lasts = 5 }, chance = 10, effect = "poff" },
	},
})
