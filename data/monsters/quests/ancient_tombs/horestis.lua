monster("Horestis", {
	description = "Horestis",
	health = 6000, experience = 3500, speed = 170,
	outfit = { look = 91 },
	race = "undead",
	corpse = 6031,

	boss = { number = 713, rank = "nemesis" },

	retarget = { every = 5, chance = 8 },
	avoids = { "fire", "energy", "poison" },

	says = { "I might be dead but I'm not gone!" },

	loot = {
		{ 12509 }, -- scorpion sceptre
		{ 3031, chance = 95, count = 243 }, -- gold coin
		{ 3035, chance = 36, count = 5 }, -- platinum coin
		{ 12483, chance = 17 }, -- pharaoh banner
		{ 3042, chance = 14, count = 5 }, -- scarab coin
		{ 12482, chance = 12 }, -- hieroglyph banner
		{ 3017, chance = 12 }, -- silver brooch
		{ 238, chance = 10, count = 3 }, -- great mana potion
		{ 239, chance = 5, count = 4 }, -- great health potion
		{ 3334, chance = 5 }, -- pharaoh sword
		{ "slightly rusted armor", chance = 4.7 }, -- ASSUMED(15.40): the chance
		{ 10290, chance = 2.5 }, -- mini mummy
		{ 8897, chance = 2.5 }, -- heavily rusted legs
		{ 3335, chance = 2.5 }, -- twin axe
		{ "slightly rusted legs", chance = 1.96 },
		{ "golden armor", chance = 1 }, -- ASSUMED(15.40): the chance
	},

	resists = { physical = -5, energy = 5, earth = 50, ["life drain"] = 100, ice = 20, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 450 } },
		{ element = "death", damage = { 200, 750 }, every = 1, chance = 12, range = 7, effect = "death area", missile = "sudden death" },
		{ element = "life drain", damage = { 400, 500 }, every = 3, chance = 17, length = 8, spread = 3, effect = "red magic" },
		{ drunk = 25, every = 3, chance = 11, radius = 6, effect = "poison area" },
		{ slows = { by = 0.35, lasts = 30 }, every = 1, chance = 25, length = 7, spread = 3, effect = "poison area" },
		-- poison
		{ over_time = { condition = "poison", total = 35, every = 2 }, chance = 30, radius = 5, effect = "poison hit" },
	},

	armor = 25, defense = 30,
	defenses = {
		{ heals = { 200, 400 }, chance = 15, effect = "blue magic" },
	},

	summons = {
		most = 2,
		{ "Sandstone Scorpion", every = 1, chance = 12 },
	},
})
