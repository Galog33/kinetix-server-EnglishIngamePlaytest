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
	flees_below = 15,
	avoids = { "fire", "energy", "poison" },

	says = { "Me mash!", "Muhahaha!", "Me strong, you weak!" },
	shouts = { "GRRRRR!" },

	loot = {
		{ 3031, chance = 50.32, count = 185 }, -- gold coin
		{ 3724, chance = 50.32, count = 3 }, -- red mushroom
		{ 236, chance = 50.32 }, -- strong health potion
		{ 3078, chance = 20 }, -- mysterious fetish
		{ 3316, chance = 50.32 }, -- orcish axe
		{ 24380, chance = 20 }, -- bone toothpick
		{ 24381, chance = 4.9 }, -- beetle carapace
		{ 24382, chance = 1.8, count = 2 }, -- bug meat
		{ 3027, chance = 12.75, count = 2 }, -- black pearl
		{ 3030, chance = 2.51, count = 3 }, -- small ruby
		{ 7452, chance = 1.94 }, -- spiked squelcher
		{ 8015, chance = 1, count = 2 }, -- onion
		{ 9057, chance = 8.87, count = 3 }, -- small topaz
		{ 16123, chance = 9.7 }, -- brown crystal splinter
		{ 17828, chance = 15.29, count = 3 }, -- pair of iron fists
		{ 2966, chance = 0.91 }, -- war drum
		{ 7439, chance = 0.91 }, -- berserk potion
		{ 10457, chance = 0.91 }, -- beetle necklace
		{ 23811, chance = 0.3 }, -- reinvigorating seeds
	},

	resists = { physical = 10, energy = -10, earth = 30, fire = 15, ice = -10, death = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 300 } },
		{ element = "physical", damage = { 117, 220 }, chance = 35, range = 7, missile = "large rock" },
		-- curse
		{ over_time = { condition = "curse", total = { 100, 200 }, every = 2 }, chance = 50, radius = 4, effect = "explosion", missile = "whirling club", aim = "target" },
	},

	armor = 35, defense = 25, mitigation = 1.32,
	defenses = {
		{ hastens = { by = 0.336, lasts = 2 }, chance = 10, effect = "red magic" },
	},
})
