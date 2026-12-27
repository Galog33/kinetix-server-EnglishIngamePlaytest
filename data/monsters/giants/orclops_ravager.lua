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
	flees_below = 15,
	avoids = { "fire", "energy" },

	says = { "Crushing! Smashing! Ripping! Yeah!!", "It's clobberin time!" },

	loot = {
		{ 3031, chance = 50.32, count = 120 }, -- gold coin
		{ 3035, chance = 50.32 }, -- platinum coin
		{ 236, chance = 50.32 }, -- strong health potion
		{ 3078, chance = 50.32 }, -- mysterious fetish
		{ 3316, chance = 20 }, -- orcish axe
		{ 3724, chance = 50.32, count = 3 }, -- red mushroom
		{ 23811, chance = 6 }, -- reinvigorating seeds
		{ 24380, chance = 4.9 }, -- bone toothpick
		{ 24381, chance = 1.8 }, -- beetle carapace
		{ 24382, chance = 12.75 }, -- bug meat
		{ 3027, chance = 2.51, count = 2 }, -- black pearl
		{ 3030, chance = 1.94, count = 2 }, -- small ruby
		{ 7452, chance = 1 }, -- spiked squelcher
		{ 8015, chance = 8.87 }, -- onion
		{ 9057, chance = 9.7 }, -- small topaz
		{ 16123, chance = 15.29, count = 3 }, -- brown crystal splinter
		{ 17828, chance = 0.91 }, -- pair of iron fists
		{ 2966, chance = 0.91 }, -- war drum
		{ 7439, chance = 0.91 }, -- berserk potion
		{ 7419, chance = 0.3 }, -- dreaded cleaver
	},

	resists = { energy = -10, earth = 100, fire = 20, ice = 20, holy = 50, death = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 240 } },
		{ element = "physical", damage = { 180, 220 }, chance = 35, range = 7, missile = "large rock" },
	},

	armor = 35, defense = 25, mitigation = 1.24,
	defenses = {
		{ hastens = { by = 0.336, lasts = 2 }, chance = 10, effect = "red magic" },
		{ heals = { 80, 150 }, chance = 17, effect = "blue magic" },
	},
})
