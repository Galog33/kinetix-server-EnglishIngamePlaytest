monster("Breach Brood", {
	health = 3500, experience = 1760, speed = 135,
	outfit = { look = 878 },
	race = "venom",
	corpse = 23392,

	bestiary = {
		number = 1235, class = "extra dimensional", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Otherworld.",
	},

	retarget = { every = 2, chance = 20 },

	says = { "Hisss!" },

	loot = {
		{ 3031, count = 100 }, -- gold coin
		{ 3035, count = 5 }, -- platinum coin
		{ 23535, chance = 15 }, -- energy bar
		{ 23545, chance = 15 }, -- energy drink
		{ 23516, chance = 15 }, -- instable proto matter
		{ 239, chance = 12.2 }, -- great health potion
		{ 238, chance = 12 }, -- great mana potion
		{ 7642, chance = 11.7 }, -- great spirit potion
		{ 23507, chance = 11.5 }, -- crystallized anger
		{ 23511, chance = 10.6 }, -- curious matter
		{ 23514, chance = 9.6 }, -- volatile proto matter
		{ 23506, chance = 9.6 }, -- plasma pearls
		{ 16124, chance = 7.4, count = 2 }, -- blue crystal splinter
		{ 16125, chance = 6.5 }, -- cyan crystal fragment
		{ 16119, chance = 4.4 }, -- blue crystal shard
		{ 16121, chance = 4.1 }, -- green crystal shard
		{ 23544, chance = 0.47 }, -- collar of red plasma
		{ 23542, chance = 0.47 }, -- collar of blue plasma
		{ "spark sphere", chance = 14.87 },
	},

	resists = { physical = -5, energy = 80, earth = -5, fire = 10, ice = 25, holy = -5, death = -5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 350 } },
		{ element = "energy", damage = { 200, 400 }, chance = 25, range = 6, effect = "stun", missile = "flash arrow" },
		{ element = "life drain", damage = { 150, 350 }, chance = 20, radius = 5, effect = "red magic" },
		{ "breach brood reducer", chance = 20 },
	},

	armor = 53, defense = 52, mitigation = 1.46,
})
