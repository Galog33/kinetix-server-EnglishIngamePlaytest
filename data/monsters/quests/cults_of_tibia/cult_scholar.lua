monster("Cult Scholar", {
	health = 1650, experience = 1100, speed = 130,
	outfit = { look = 145, head = 19, body = 77, legs = 3, feet = 20, addons = 1 },
	corpse = 22017,
	pushes_creatures = false,

	bestiary = {
		number = 1514, class = "human", kills = { 50, 500, 1000 }, points = 25, stars = 3, occurrence = "uncommon",
		places = "Forbidden Temple (Carlin).",
	},

	retarget = { every = 4, chance = 20 },
	avoids = { "fire", "energy", "poison" },
	events = { "CarlinVortexDeath" },

	says = { "The Secrets are ours alone!" },

	loot = {
		{ 3446, chance = 90.45, count = 10 }, -- bolt
		{ 3031, chance = 75.41, count = 30 }, -- gold coin
		{ 3592, chance = 15.4 }, -- grapes
		{ 239, chance = 12.34, count = 2 }, -- great health potion
		{ 3577, chance = 5 }, -- meat
		{ 3349, chance = 0.83 }, -- crossbow
		{ 3563, chance = 0.76 }, -- green tunic
		{ 3048, chance = 0.7, count = 2 }, -- might ring
		{ 3003, chance = 1 }, -- rope
		{ 3572, chance = 1 }, -- scarf
		{ 2815, chance = 0.83 }, -- scroll
		{ 3028, chance = 0.83 }, -- small diamond
		{ 3279, chance = 0.13 }, -- war hammer
		{ 3269, chance = 0.83 }, -- halberd
		{ 3415, chance = 0.33 }, -- guardian shield
		{ 3371, chance = 0.23 }, -- knight legs
		{ 3369, chance = 0.2 }, -- warrior helmet
	},

	resists = { physical = 20, energy = 30, earth = 30, fire = 30, ice = 30, holy = 30, death = 30 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 10, 580 } },
	},

	armor = 30, defense = 50, mitigation = 1.18,
	defenses = {
		{ heals = { 20, 80 }, every = 4, chance = 25, effect = "blue magic" },
	},
})
