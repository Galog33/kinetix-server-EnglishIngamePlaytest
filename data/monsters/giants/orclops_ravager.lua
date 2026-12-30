monster("Orclops Ravager", {
	health = 1200, experience = 1100, speed = 130,
	outfit = { look = 935, head = 94, body = 1, legs = 80, feet = 94 },
	corpse = 25074,
	pushes_creatures = false,

	bestiary = {
		number = 1320, class = "giant", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Desecrated Glade",
	},

	retarget = false,
	flees_below = 100,
	avoids = { "fire", "energy" },

	says = { "Crushing! Smashing! Ripping! Yeah!!", "It's clobberin time!" },

	loot = {
		{ 3031, chance = 100, count = 120 }, -- gold coin
		{ 3035, chance = 50.32 }, -- platinum coin
		{ 24382, chance = 19.3 }, -- bug meat
		{ 24381, chance = 18.4 }, -- beetle carapace
		{ 24380, chance = 17.9 }, -- bone toothpick
		{ 236, chance = 16.3 }, -- strong health potion
		{ 23811, chance = 10.1 }, -- reinvigorating seeds
		{ 3316, chance = 8.09 }, -- orcish axe
		{ 3724, chance = 8.01, count = 3 }, -- red mushroom
		{ 3078, chance = 6.34 }, -- mysterious fetish
		{ 9057, chance = 3.72, count = 2 }, -- small topaz
		{ 3030, chance = 3.14, count = 3 }, -- small ruby
		{ 8015, chance = 3.07, count = 2 }, -- onion
		{ 16123, chance = 2.63, count = 2 }, -- brown crystal splinter
		{ 3027, chance = 2.51, count = 2 }, -- black pearl
		{ 7452, chance = 1.53 }, -- spiked squelcher
		{ 17828, chance = 0.91 }, -- pair of iron fists
		{ 2966, chance = 0.91 }, -- war drum
		{ 7439, chance = 0.91 }, -- berserk potion
		{ 7419, chance = 0.00919 }, -- dreaded cleaver
	},

	resists = { energy = -10, earth = 100, fire = 20, ice = 20, holy = 50, death = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 240 } },
		{ element = "physical", damage = { 180, 220 }, chance = 35, range = 7, missile = "large rock" },
	},

	armor = 35, defense = 25, mitigation = 1.96,
	defenses = {
		{ hastens = { by = 0.336, lasts = 2 }, chance = 10, effect = "red magic" },
		{ heals = { 80, 150 }, chance = 17, effect = "blue magic" },
	},
})
