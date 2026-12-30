monster("Omnivora", {
	health = 1200, experience = 750, speed = 105,
	outfit = { look = 717 },
	corpse = 21995,

	bestiary = {
		number = 1141, class = "plant", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Tiquanda Medusa Tower.",
	},

	steady = 80,
	avoids = { "fire", "energy" },

	says = { "TRRRK!", "TRRRK! TRRRK!" },

	loot = {
		{ 3031, chance = 97, count = 145 }, -- gold coin
		{ 3578, chance = 10.1 }, -- fish
		{ 3582, chance = 9.97 }, -- ham
		{ 3723, chance = 9.79, count = 3 }, -- white mushroom
		{ 3052, chance = 0.95 }, -- life ring
		{ 3297, chance = 0.78 }, -- serpent sword
		{ 16123, chance = 0.76 }, -- brown crystal splinter
		{ 814, chance = 0.7 }, -- terra amulet
		{ 16124, chance = 0.63 }, -- blue crystal splinter
		{ 16122, chance = 0.598 }, -- green crystal splinter
		{ 813, chance = 0.56 }, -- terra boots
		{ 3069, chance = 0.43 }, -- necrotic rod
		{ 8072, chance = 0.32 }, -- spellbook of enlightenment
		{ 6299, chance = 0.162 }, -- death ring
		{ 12311, chance = 0.1 }, -- carrot on a stick
	},

	resists = { energy = 10, earth = 100, fire = -10, ice = 20, death = 20 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 150 } },
		{ slows = { by = 0.35, lasts = 12 }, every = 4, chance = 20, range = 7, missile = "poison" },
		{ element = "earth", damage = { 80, 100 }, chance = 20, range = 7, missile = "poison" },
		{ element = "earth", damage = { 50, 100 }, chance = 10, length = 8, effect = "poison area" },
	},

	armor = 38, defense = 35, mitigation = 1.56,
	defenses = {
		{ heals = { 250, 400 }, chance = 15, effect = "blue magic" },
	},
})
