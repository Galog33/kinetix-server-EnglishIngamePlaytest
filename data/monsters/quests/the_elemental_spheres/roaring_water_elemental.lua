monster("Roaring Water Elemental", {
	health = 1750, experience = 1300, speed = 195,
	outfit = { look = 11 },
	race = "undead",
	corpse = 8137,
	pushes_creatures = false,

	retarget = { every = 20, chance = 15 },
	flees_below = 1, steady = 85,
	avoids = { "energy" },

	shouts = { "BLUB BLUB", "SWASHHH" },

	loot = {
		{ "gold coin", chance = 27, count = 90 },
		{ "gold coin", chance = 27, count = 87 },
		{ "iced soil", chance = 9 },
		{ "small sapphire", chance = 4.125, count = 2 },
		{ 281, chance = 2.1 }, -- giant shimmering pearl
		{ "northwind rod", chance = 0.75 },
	},

	resists = { physical = 45, earth = 100, fire = 100, drown = 100, ice = 100, holy = 40, death = 1 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 225 } },
		{ element = "ice", damage = { 240, 320 }, every = 1, chance = 15, radius = 2, effect = "energy loss", missile = "ice", aim = "target" },
	},

	armor = 30, defense = 30,
	defenses = {
		{ heals = { 90, 150 }, chance = 15, effect = "blue magic" },
	},
})
