monster("Sparkion", {
	health = 2700, experience = 1520, speed = 151,
	outfit = { look = 877 },
	race = "venom",
	corpse = 23388,

	bestiary = {
		number = 1234, class = "extra dimensional", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Otherworld",
	},

	retarget = { every = 2, chance = 15 },

	says = { "Zzing!", "Frizzle!" },

	loot = {
		{ 3031, count = 100 }, -- gold coin
		{ 3035, chance = 89.9, count = 3 }, -- platinum coin
		{ 23502, chance = 15 }, -- sparkion claw
		{ 23545, chance = 15 }, -- energy drink
		{ 23535, chance = 14.6 }, -- energy bar
		{ 23505, chance = 14.1 }, -- sparkion stings
		{ 23504, chance = 11.1 }, -- sparkion legs
		{ 238, chance = 10.1, count = 2 }, -- great mana potion
		{ 7642, chance = 9.7, count = 2 }, -- great spirit potion
		{ 239, chance = 9.5, count = 2 }, -- great health potion
		{ 23503, chance = 9.1 }, -- sparkion tail
		{ 16124, chance = 8.6 }, -- blue crystal splinter
		{ 16125, chance = 6 }, -- cyan crystal fragment
		{ 3029, chance = 4.9, count = 2 }, -- small sapphire
		{ 16119, chance = 4.2 }, -- blue crystal shard
		{ 3041, chance = 1 }, -- blue gem
		{ 3073, chance = 0.92 }, -- wand of cosmic energy
		{ 23531, chance = 0.37 }, -- ring of green plasma
		{ 50150, chance = 0.259 }, -- ring of orange plasma
		{ 23529, chance = 0.24 }, -- ring of blue plasma
		{ 23543, chance = 0.24 }, -- collar of green plasma
		{ 23542, chance = 0.24 }, -- collar of blue plasma
		{ 23533, chance = 0.217 }, -- ring of red plasma
		{ 23544, chance = 0.2 }, -- collar of red plasma
		{ 50152, chance = 0.129 }, -- collar of orange plasma
	},

	resists = { physical = 5, energy = 90, earth = -15, fire = 15, ice = 70, holy = 5, death = 5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 400 } },
		{ element = "physical", damage = { 250, 400 }, chance = 20, length = 6, effect = "groundshaker" },
		{ element = "energy", damage = { 200, 400 }, chance = 25, range = 5, effect = "energy hit", missile = "energy ball" },
		-- energy damage
		{ over_time = { condition = "energy", total = { 300, 600 }, every = 2 }, chance = 20, range = 6, radius = 4, effect = "purple energy", missile = "energy", aim = "target" },
	},

	armor = 40, defense = 40, mitigation = 2.09,
	defenses = {
		{ hastens = { by = 0.4, lasts = 6 }, chance = 10, effect = "red magic" },
		{ heals = { 50, 180 }, chance = 5, effect = "blue magic" },
	},
})
