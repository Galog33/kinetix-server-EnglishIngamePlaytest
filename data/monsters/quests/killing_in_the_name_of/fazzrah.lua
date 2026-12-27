monster("Fazzrah", {
	description = "Fazzrah",
	health = 2955, experience = 2600, speed = 145,
	outfit = { look = 343 },
	corpse = 10367,
	reward_boss = true, pushes_creatures = false,

	retarget = { every = 5, chance = 8 },
	avoids = { "fire", "energy" },

	loot = {
		{ 3031, count = 292 }, -- gold coin
		{ 5876 }, -- lizard leather
		{ 5881 }, -- lizard scale
		{ 3035, count = 5 }, -- platinum coin
		{ 236 }, -- strong health potion
		{ 10413 }, -- zaogun flag
		{ 10414 }, -- zaogun shoulderplates
		{ 239, chance = 75, count = 3 }, -- great health potion
		{ 10386, chance = 75 }, -- zaoan shoes
		{ 3032, chance = 71, count = 5 }, -- small emerald
		{ 10289, chance = 25 }, -- red lantern
		{ 10387, chance = 6.25 }, -- zaoan legs
		{ 10384, chance = 3.13 }, -- zaoan armor
	},

	resists = { physical = 5, energy = 20, fire = 55, ice = 15, death = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 320 } },
		{ element = "earth", damage = { 220, 270 }, chance = 25, range = 7, effect = "green rings", missile = "poison" },
	},

	armor = 35, defense = 35,
	defenses = {
		{ heals = { 168, 296 }, chance = 10, effect = "green magic" },
	},
})
