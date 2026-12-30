monster("Vok the Freakish", {
	description = "Vok the Freakish",
	health = 32000, experience = 27000, speed = 142,
	outfit = { look = 1268, body = 98, feet = 94 },
	race = "undead",
	corpse = 32610,
	illusionable = true, reward_boss = true,

	boss = { number = 1892, rank = "archfoe" },

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },

	loot = {
		{ "platinum coin", count = 10 },
		{ "cursed bone", chance = 40, count = 10 },
		{ "skull coin", chance = 40 },
		{ "white gem", chance = 40, count = 2 },
		{ "moonstone", chance = 30 },
		{ "gemmed figurine", chance = 20 },
		{ "ornate crossbow", chance = 10 },
		{ "emerald bangle", chance = 6.45 },
		{ 3039, chance = 6.1, count = 2 }, -- red gem. ASSUMED(15.40): the chance
		{ "small stone", chance = 4.35 },
		{ "crystal crossbow", chance = 3.62 },
		{ "silver hand mirror", chance = 0.15 },
		{ "death toll", chance = 0.15 },
		{ "pair of nightmare boots", chance = 0.15 },
	},

	resists = { physical = 50, energy = 100, ice = -10, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 100, 500 } },
		{ element = "earth", damage = { 300, 500 }, every = 1.5, chance = 15, radius = 3, effect = "poison hit", missile = "envenomed arrow", aim = "target" },
		{ element = "energy", damage = { 300, 650 }, every = 1.5, chance = 25, length = 4, effect = "energy hit" },
		{ element = "death", damage = { 300, 650 }, every = 1.5, chance = 35, radius = 4, effect = "death area", aim = "target" },
		{ element = "earth", damage = { 300, 650 }, every = 1.5, chance = 20, radius = 4, effect = "green rings", aim = "target" },
	},

	armor = 82, defense = 40,
})
