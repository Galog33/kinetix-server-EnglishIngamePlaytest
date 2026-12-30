monster("Mountain Troll", {
	health = 30, experience = 12, speed = 55,
	outfit = { look = 15 },
	corpse = 5960,
	pushable = true, pushes_items = false, pushes_creatures = false,

	retarget = false,
	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },

	loot = {
		{ 3031, count = 8 }, -- gold coin
		{ 3577, chance = 27.98, count = 2 }, -- meat
		{ 3003, chance = 7.87 }, -- rope
		{ 3277, chance = 6.8 }, -- spear
		{ 3361, chance = 4.06 }, -- leather armor
		{ 3268, chance = 3.59 }, -- hand axe
		{ 3336, chance = 3.51 }, -- studded club
		{ 3272, chance = 3.47 }, -- rapier
		{ 9689, chance = 0.92 }, -- bunch of troll hair
		{ 21352, chance = 0.755 }, -- lightest missile rune
	},

	resists = { physical = -15, earth = -10, fire = 15, ice = 15, death = -10 },

	attacks = {
		{ "melee", skill = 10, attack = 9 },
	},

	defense = 2, mitigation = 0.16,
})
