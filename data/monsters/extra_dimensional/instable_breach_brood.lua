monster("Instable Breach Brood", {
	health = 2200, experience = 1100, speed = 135,
	outfit = { look = 878 },
	race = "venom",
	corpse = 23392,

	bestiary = {
		number = 1265, class = "extra dimensional", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Otherworld Dwarf Bridge",
	},

	retarget = { every = 2, chance = 10 },
	avoids = { "energy" },

	says = { "Hisss!" },

	loot = {
		{ 3031, count = 100 }, -- gold coin
		{ 3035, chance = 69.7, count = 2 }, -- platinum coin
		{ 23521, chance = 10.2 }, -- crystal bone
		{ 23506, chance = 10.1 }, -- plasma pearls
		{ 23545, chance = 4.9 }, -- energy drink
		{ 7642, chance = 4.8 }, -- great spirit potion
		{ 238, chance = 4.4 }, -- great mana potion
		{ 23535, chance = 4.2 }, -- energy bar
		{ 239, chance = 4.2 }, -- great health potion
		{ 16124, chance = 3.96 }, -- blue crystal splinter
		{ 16121, chance = 3.4 }, -- green crystal shard
		{ 16125, chance = 3.3 }, -- cyan crystal fragment
		{ 16119, chance = 2.1 }, -- blue crystal shard
	},

	resists = { energy = 75, earth = -15, fire = 40, ice = 30, death = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 240 } },
		{ element = "energy", damage = { 160, 250 }, chance = 25, range = 6, effect = "stun", missile = "flash arrow" },
		{ element = "life drain", damage = { 80, 200 }, chance = 20, radius = 5, effect = "red magic" },
		{ "breach brood reducer", chance = 20 },
	},

	armor = 43, defense = 35, mitigation = 2.09,
})
