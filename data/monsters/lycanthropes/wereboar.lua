monster("Wereboar", {
	health = 2200, experience = 2000, speed = 150,
	outfit = { look = 721 },
	corpse = 22066,

	bestiary = {
		number = 1143, class = "lycanthrope", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Grimvale underground, were-beasts cave south-west of Edron and in the Last Sanctum east of Cormaya.",
	},

	flees_below = 275, steady = 80,
	avoids = { "fire" },

	shouts = { "GRUNT" },

	loot = {
		{ 3031, chance = 97, count = 242 }, -- gold coin
		{ 3035, chance = 18.2, count = 5 }, -- platinum coin
		{ 676, chance = 5, count = 2 }, -- small enchanted ruby
		{ 3725, chance = 2 }, -- brown mushroom
		{ 7643, chance = 2.21 }, -- ultimate health potion
		{ 236, chance = 1.2 }, -- strong health potion
		{ 22053, chance = 1.9 }, -- wereboar hooves
		{ 22087, chance = 0.95 }, -- wereboar loincloth
		{ 22054, chance = 0.78 }, -- wereboar tusks
		{ 7439, chance = 0.7 }, -- berserk potion
		{ 7432, chance = 0.36 }, -- furry club
		{ 3081, chance = 0.43 }, -- stone skin amulet
		{ 7419, chance = 0.32 }, -- dreaded cleaver
		{ 22085, chance = 0.2 }, -- fur armor
		{ 22102, chance = 0.2 }, -- wereboar trophy
		{ 22060, chance = 0.2 }, -- werewolf amulet
		{ 22083, chance = 0.2 }, -- moonlight crystals
	},

	resists = { energy = 15, earth = 50, fire = -5, ice = 5, holy = -5, death = 50 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 50, attack = 60, over_time = { condition = "poison", total = 140, every = 4 } },
		{ "melee", damage = { 0, 385 } },
		{ hastens = { by = 0, lasts = 10 }, every = 4, chance = 20, radius = 7, effect = "poff", aim = "target" },
	},

	armor = 32, defense = 30, mitigation = 0.78,
	defenses = {
		{ heals = { 50, 100 }, chance = 25, effect = "blue magic" },
		{ invisible = 10, chance = 20, effect = "blue magic" },
	},
})
