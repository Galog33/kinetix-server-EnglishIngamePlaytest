monster("The Noxious Spawn", {
	description = "The Noxious Spawn",
	health = 9500, experience = 6000, speed = 180,
	outfit = { look = 220 },
	race = "venom",
	corpse = 4388,

	retarget = { every = 5, chance = 8 },
	flees_below = 275,
	avoids = { "fire", "energy", "poison" },

	says = { "I bring you deathhhh, mortalssss" },

	loot = {
		{ 9694 }, -- snake skin
		{ 10313 }, -- winged tail
		{ 3035, chance = 80, count = 5 }, -- platinum coin
		{ 238, chance = 72, count = 4 }, -- great mana potion
		{ 3032, chance = 68, count = 5 }, -- small emerald
		{ 7386, chance = 45 }, -- mercenary sword
		{ 3428, chance = 43 }, -- tower shield
		{ 7456, chance = 39 }, -- noble axe
		{ 2903, chance = 35 }, -- golden mug
		{ 3381, chance = 29 }, -- crown armor
		{ 7368, chance = 27, count = 78 }, -- assassin star
		{ 3732, chance = 19 }, -- green mushroom
		{ 3052, chance = 13 }, -- life ring
		{ 8074, chance = 13 }, -- spellbook of mind control
		{ 3392, chance = 4 }, -- royal helmet
		{ "medusa shield", chance = 2.5 }, -- ASSUMED(15.40): the chance
		{ 8052, chance = 2 }, -- swamplair armor
	},

	resists = { energy = -10, earth = 100, fire = -10, ice = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 250 } },
		{ slows = { by = 0.37, lasts = 12 }, every = 4, chance = 20, range = 7, missile = "poison" },
		{ element = "earth", damage = { 0, 550 }, chance = 7, length = 8, spread = 3, effect = "poison area" },
		{ element = "life drain", damage = { 0, 550 }, chance = 9, length = 8, spread = 3, effect = "red sound" },
		{ element = "earth", damage = { 0, 300 }, chance = 12, range = 1, effect = "poison area", missile = "poison" },
		{ becomes = { item = 3976, lasts = 4 }, chance = 11, range = 7, effect = "blue magic" },
	},

	armor = 18, defense = 25,
	defenses = {
		{ heals = { 900, 1000 }, chance = 10, effect = "blue magic" },
	},
})
