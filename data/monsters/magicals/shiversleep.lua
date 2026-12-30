monster("Shiversleep", {
	description = "Shiversleep",
	health = 4600, experience = 1900, speed = 135,
	outfit = { look = 592 },
	corpse = 20163,

	retarget = { every = 5, chance = 8 },
	avoids = { "fire", "energy" },

	loot = {
		{ "platinum coin", chance = 82, count = 7 }, -- ASSUMED(15.40): the chance
		{ "gold coin", chance = 75, count = 44 }, -- ASSUMED(15.40): the chance
		{ "ultimate health potion", chance = 15 }, -- ASSUMED(15.40): the chance
		{ "trapped bad dream monster", chance = 13 }, -- ASSUMED(15.40): the chance
		{ "great mana potion", chance = 13 }, -- ASSUMED(15.40): the chance
		{ "cluster of solace", chance = 12 }, -- ASSUMED(15.40): the chance
		{ "small amethyst", chance = 8.8, count = 2 }, -- ASSUMED(15.40): the chance
		{ "small topaz", chance = 8, count = 3 }, -- ASSUMED(15.40): the chance
		{ "blue crystal splinter", chance = 7.5 }, -- ASSUMED(15.40): the chance
		{ "small ruby", chance = 7.1, count = 2 }, -- ASSUMED(15.40): the chance
	},

	resists = { earth = 100, fire = 35, ["life drain"] = 100, ice = 10, holy = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 450 } },
		{ element = "earth", damage = { 300, 685 }, every = 1.8, chance = 10, length = 7, effect = "stones" },
		{ element = "earth", damage = { 250, 590 }, chance = 9, radius = 6, effect = "big plants" },
	},

	armor = 55, defense = 55,
})
