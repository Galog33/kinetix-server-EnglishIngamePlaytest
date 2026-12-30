monster("Reality Reaver", {
	health = 3900, experience = 2480, speed = 170,
	outfit = { look = 879 },
	race = "venom",
	corpse = 23412,

	bestiary = {
		number = 1224, class = "extra dimensional", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Otherworld",
	},

	retarget = { every = 2, chance = 25 },
	avoids = { "poison" },

	says = { "Ssshhh!" },

	loot = {
		{ 3031, count = 100 }, -- gold coin
		{ 3035, count = 6 }, -- platinum coin
		{ 23545, chance = 15, count = 2 }, -- energy drink
		{ 23535, chance = 15, count = 2 }, -- energy bar
		{ 23508, chance = 15 }, -- energy vein
		{ 23520, chance = 14.7 }, -- plasmatic lightning
		{ 7642, chance = 11.4, count = 2 }, -- great spirit potion
		{ 238, chance = 10.3, count = 2 }, -- great mana potion
		{ 239, chance = 9.7, count = 2 }, -- great health potion
		{ 23506, chance = 9.7 }, -- plasma pearls
		{ 23515, chance = 9.6 }, -- dangerous proto matter
		{ 16124, chance = 7.9, count = 2 }, -- blue crystal splinter
		{ 16126, chance = 6 }, -- red crystal fragment
		{ 16120, chance = 4.4 }, -- violet crystal shard
		{ 16119, chance = 4 }, -- blue crystal shard
		{ 3039, chance = 2.6 }, -- red gem
		{ "wand of starstorm", chance = 0.891 },
		{ 828, chance = 0.52 }, -- lightning headband
		{ "focus cape", chance = 0.389 },
		{ 3036, chance = 0.37 }, -- violet gem
		{ 23529, chance = 0.37 }, -- ring of blue plasma
		{ 23533, chance = 0.307 }, -- ring of red plasma
		{ 23544, chance = 0.3 }, -- collar of red plasma
		{ 50152, chance = 0.274 }, -- collar of orange plasma
		{ 50150, chance = 0.264 }, -- ring of orange plasma
		{ 23543, chance = 0.241 }, -- collar of green plasma
		{ 23542, chance = 0.234 }, -- collar of blue plasma
		{ 23531, chance = 0.22 }, -- ring of green plasma
	},

	resists = { energy = 85, earth = -10, fire = 10, ice = 20, death = 5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 500 } },
		{ element = "energy", damage = { 180, 400 }, chance = 20, range = 5, radius = 5, effect = "purple energy", missile = "energy ball", aim = "target" },
		{ "reality reaver wave", damage = { 200, 500 }, chance = 20 },
		-- energy damage
		{ over_time = { condition = "energy", total = { 400, 800 }, every = 2 }, chance = 20, radius = 5, effect = "stun" },
	},

	armor = 51, defense = 50, mitigation = 2.81,
	defenses = {
		{ invisible = 10, chance = 15, effect = "poff" },
		{ hastens = { by = 0.38, lasts = 8 }, chance = 10, effect = "hit area" },
	},
})
