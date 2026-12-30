-- ASSUMED(15.40): how it attacks, its speed, armor, like the Spitter.
monster("The Hungerer", {
	description = "The Hungerer",
	health = 2000, experience = 1700, speed = 135,
	outfit = { look = 461 },
	race = "venom",
	corpse = 13979,
	prey = false,

	boss = { number = 1125, rank = "nemesis" },

	avoids = { "fire", "energy" },

	loot = {
		{ "platinum coin", chance = 86 }, -- ASSUMED(15.40): the chance
		{ "gold coin", chance = 80, count = 190 }, -- ASSUMED(15.40): the chance
		{ "mastermind potion", chance = 15 }, -- ASSUMED(15.40): the chance
		{ "compound eye", chance = 15 }, -- ASSUMED(15.40): the chance
		{ "great mana potion", chance = 13 }, -- ASSUMED(15.40): the chance
		{ "great health potion", chance = 10 }, -- ASSUMED(15.40): the chance
		{ "small amethyst", chance = 8.8, count = 2 }, -- ASSUMED(15.40): the chance
		{ "brown mushroom", chance = 7, count = 3 }, -- ASSUMED(15.40): the chance
		{ "green gem", chance = 5 }, -- ASSUMED(15.40): the chance
		{ "crystal sword", chance = 4.7 }, -- ASSUMED(15.40): the chance
		{ 3053, chance = 1.5 }, -- time ring. ASSUMED(15.40): the chance
		{ "platinum amulet", chance = 0.85 }, -- ASSUMED(15.40): the chance
		{ "calopteryx cape", chance = 0.83 }, -- ASSUMED(15.40): the chance
		{ "crusader helmet", chance = 0.74 }, -- ASSUMED(15.40): the chance
		{ "grasshopper legs", chance = 0.18 }, -- ASSUMED(15.40): the chance
	},

	resists = { energy = -11, earth = 100, fire = 20, ice = -5, death = 15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 168 }, over_time = { condition = "poison", total = 240, every = 4 } },
		{ element = "earth", damage = { 112, 179 }, chance = 20, range = 7, radius = 3, effect = "poison area", missile = "poison", aim = "target" },
		{ slows = { by = 0.6, lasts = 15 }, chance = 15, range = 7, missile = "poison" },
	},

	armor = 48, defense = 48, mitigation = 2.54,
})
