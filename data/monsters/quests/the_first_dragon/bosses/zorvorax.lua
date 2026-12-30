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
		{ 6299, chance = 100 }, -- death ring
		{ 10316, chance = 100, count = 2 }, -- unholy bone
		{ 9058, chance = 75.4 }, -- gold ingot
		{ 3035, chance = 69.6, count = 4 }, -- platinum coin
		{ 7430, chance = 39.4 }, -- dragonbone staff
		{ 239, chance = 36.8, count = 3 }, -- great health potion
		{ "great mana potion", chance = 35.4 },
		{ 7642, chance = 32.3, count = 3 }, -- great spirit potion
		{ "hardened bone", chance = 31.2 },
		{ "demonic essence", chance = 28.3 },
		{ 8896, chance = 26.67 }, -- slightly rusted armor
		{ 5741, chance = 6.08 }, -- skull helmet
		{ 5944, chance = 4.23 }, -- soul orb
		{ 3057, chance = 1.59 }, -- amulet of loss
		{ 12304, chance = 0.5 }, -- maxilla maximus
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
