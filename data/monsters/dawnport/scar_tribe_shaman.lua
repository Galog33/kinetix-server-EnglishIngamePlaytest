monster("Scar Tribe Shaman", {
	health = 115, experience = 85, speed = 78,
	outfit = { look = 6 },
	corpse = 5978,
	illusionable = true, pushes_creatures = false,

	retarget = { every = 2, chance = 50 },
	prefers = { nearest = 100 },
	distance = 4, flees_below = 15,

	loot = {
		{ 11452, chance = 3.7 }, -- broken shamanic staff
		{ 3597, chance = 11.11, count = 2 }, -- corncob
		{ 3031, count = 17 }, -- gold coin
		{ 10196, chance = 11.11 }, -- orc tooth
		{ 11478, chance = 3.7 }, -- shamanic hood
		{ 3277, chance = 55.56 }, -- spear
		{ 3378, chance = 3.7 }, -- studded armor
		{ 3362, chance = 11.11 }, -- studded legs
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 10, attack = 10 },
		{ element = "energy", damage = { 10, 25 }, chance = 13, range = 7, effect = "energy hit", missile = "energy" },
		{ element = "fire", damage = { 5, 30 }, chance = 8, range = 7, radius = 1, effect = "fire area", missile = "fire", aim = "target" },
	},

	armor = 6, defense = 11,
	defenses = {
		{ heals = { 25, 35 }, chance = 25, effect = "blue magic" },
	},

	summons = {
		most = 4,
		{ "Snake", chance = 25, most = 3 },
	},
})
