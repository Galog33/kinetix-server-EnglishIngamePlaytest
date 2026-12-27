monster("Zorvorax", {
	description = "zorvorax",
	health = 10000, experience = 9000, speed = 175,
	outfit = { look = 928 },
	race = "undead",
	corpse = 6305,

	boss = { number = 1375, rank = "archfoe" },

	retarget = { every = 2, chance = 5 },
	flees_below = 800,
	avoids = { "fire", "energy" },

	loot = {
		{ 24942 }, -- bones of zorvorax
		{ 3031, count = 24 }, -- gold coin
		{ 239, chance = 20, count = 3 }, -- great health potion
		{ 7642, chance = 20, count = 3 }, -- great spirit potion
		{ 12304, chance = 0.5 }, -- maxilla maximus
		{ 3035, chance = 40, count = 4 }, -- platinum coin
		{ 5944 }, -- soul orb
		{ 5741, chance = 25 }, -- skull helmet
		{ 9058, chance = 25 }, -- gold ingot
		{ 3057, chance = 25 }, -- amulet of loss
		{ 7430, chance = 25 }, -- dragonbone staff
		{ 8896, chance = 26.67 }, -- slightly rusted armor
		{ 6299, chance = 13.33 }, -- death ring
		{ 10316, chance = 50, count = 2 }, -- unholy bone
	},

	resists = { physical = 10, earth = 100, drown = 100, ice = 10, holy = -10, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 112, attack = 85 },
		{ element = "death", damage = { 120, 650 }, chance = 15, range = 7, radius = 5, effect = "black smoke", missile = "death", aim = "target" },
		{ element = "fire", damage = { 330, 805 }, chance = 11, range = 7, missile = "fire" },
		{ "undead dragon curse", chance = 10 },
		{ element = "death", damage = { 300, 780 }, chance = 9, length = 8, spread = 3, effect = "small clouds" },
	},

	armor = 52, defense = 64,
	defenses = {
		{ heals = { 450, 550 }, chance = 55, effect = "red magic" },
	},
})
