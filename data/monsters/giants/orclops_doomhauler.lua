monster("Orclops Doomhauler", {
	health = 1700, experience = 1450, speed = 120,
	outfit = { look = 934 },
	corpse = 25078,
	pushes_creatures = false,

	bestiary = {
		number = 1314, class = "giant", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Desecrated Glade, Edron Orc Cave",
	},

	retarget = false,
	flees_below = 20,
	avoids = { "fire", "energy", "poison" },

	says = { "Me mash!", "Muhahaha!", "Me strong, you weak!" },
	shouts = { "GRRRRR!" },

	loot = {
		{ 3031, chance = 100, count = 185 }, -- gold coin
		{ 24382, chance = 20.1 }, -- bug meat
		{ 24380, chance = 20 }, -- bone toothpick
		{ 236, chance = 16.6 }, -- strong health potion
		{ 24381, chance = 15 }, -- beetle carapace
		{ 3724, chance = 8.17, count = 3 }, -- red mushroom
		{ 3316, chance = 8.04 }, -- orcish axe
		{ 3078, chance = 6.12 }, -- mysterious fetish
		{ 3030, chance = 3.35, count = 3 }, -- small ruby
		{ 3027, chance = 3.15, count = 2 }, -- black pearl
		{ 9057, chance = 3.09, count = 2 }, -- small topaz
		{ 8015, chance = 2.95, count = 2 }, -- onion
		{ 16123, chance = 2.39, count = 2 }, -- brown crystal splinter
		{ 17828, chance = 1.43 }, -- pair of iron fists
		{ 7452, chance = 1.42 }, -- spiked squelcher
		{ 2966, chance = 0.91 }, -- war drum
		{ 7439, chance = 0.91 }, -- berserk potion
		{ 10457, chance = 0.91 }, -- beetle necklace
		{ "dreaded cleaver", chance = 0.0041 }, -- ASSUMED(15.40): the chance
	},

	resists = { physical = 10, energy = -10, earth = 30, fire = 15, ice = -10, death = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 300 } },
		{ element = "physical", damage = { 117, 220 }, chance = 35, range = 7, missile = "large rock" },
		-- curse
		{ over_time = { condition = "curse", total = { 100, 200 }, every = 2 }, chance = 50, radius = 4, effect = "explosion", missile = "whirling club", aim = "target" },
	},

	armor = 35, defense = 25, mitigation = 2.09,
	defenses = {
		{ hastens = { by = 0.336, lasts = 2 }, chance = 10, effect = "red magic" },
	},
})
