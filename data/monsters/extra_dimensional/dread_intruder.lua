monster("Dread Intruder", {
	health = 4500, experience = 2400, speed = 165,
	outfit = { look = 882 },
	race = "venom",
	corpse = 23478,

	bestiary = {
		number = 1260, class = "extra dimensional", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Otherworld",
	},

	retarget = { every = 2, chance = 25 },

	says = { "Whirr!" },

	loot = {
		{ 3031, count = 100 }, -- gold coin
		{ 3031, count = 89 }, -- gold coin
		{ 3035, count = 8 }, -- platinum coin
		{ 23545, chance = 20.1 }, -- energy drink
		{ 23535, chance = 19.7 }, -- energy bar
		{ 23519, chance = 15 }, -- frozen lightning
		{ 23516, chance = 14.8 }, -- instable proto matter
		{ 7642, chance = 14 }, -- great spirit potion
		{ 7643, chance = 13.5 }, -- ultimate health potion
		{ 238, chance = 12.7 }, -- great mana potion
		{ 23523, chance = 11.8 }, -- energy ball
		{ 23510, chance = 9.6 }, -- odd organ
		{ 16124, chance = 9.5 }, -- blue crystal splinter
		{ 16125, chance = 6.2 }, -- cyan crystal fragment
		{ 3030, chance = 5.4, count = 2 }, -- small ruby
		{ 3029, chance = 5.4, count = 2 }, -- small sapphire
		{ 3033, chance = 5, count = 2 }, -- small amethyst
		{ 16120, chance = 4.5 }, -- violet crystal shard
		{ 3036, chance = 1 }, -- violet gem
		{ 50150, chance = 0.291 }, -- ring of orange plasma
		{ 23531, chance = 0.277 }, -- ring of green plasma
		{ 23533, chance = 0.247 }, -- ring of red plasma
		{ 23542, chance = 0.23 }, -- collar of blue plasma
		{ 23543, chance = 0.23 }, -- collar of green plasma
		{ 23529, chance = 0.23 }, -- ring of blue plasma
		{ 23544, chance = 0.192 }, -- collar of red plasma
		{ 50152, chance = 0.188 }, -- collar of orange plasma
	},

	resists = { energy = 90, fire = 10, ice = 5, holy = -10, death = 80 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 500 } },
		-- energy damage
		{ over_time = { condition = "energy", total = { 400, 600 }, every = 2 }, chance = 20, radius = 5, effect = "energy hit" },
		{ element = "death", damage = { 250, 400 }, chance = 25, range = 4, radius = 4, effect = "death area", missile = "sudden death", aim = "target" },
		{ "dread intruder wave", damage = { 350, 550 }, chance = 25 },
	},

	armor = 50, defense = 50, mitigation = 2.44,
	defenses = {
		{ heals = { 80, 250 }, chance = 5, effect = "blue magic" },
	},
})
