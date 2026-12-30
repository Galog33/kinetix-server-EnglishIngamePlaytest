-- ASSUMED(15.40): how often each attack comes, its speed, armor, like the Lizard Dragon Priest.
monster("Flamecaller Zazrak", {
	description = "Flamecaller Zazrak",
	health = 2690, experience = 3031, speed = 128,
	outfit = { look = 339 },
	corpse = 10363,
	prey = false,

	boss = { number = 637, rank = "nemesis" },

	distance = 4, avoids = { "energy" },

	says = {
		"I ssssmell warm blood!",
		"Shhhhhhhh.",
	},

	loot = {
		{ "dragon priest's wandtip" }, -- ASSUMED(15.40): the chance
		{ "gold coin", chance = 80, count = 34 }, -- ASSUMED(15.40): the chance
		{ "great mana potion", chance = 13 }, -- ASSUMED(15.40): the chance
		{ "yellow gem", chance = 5.4 }, -- ASSUMED(15.40): the chance
		{ "bunch of ripe rice", chance = 4.8 }, -- ASSUMED(15.40): the chance
		{ 3052, chance = 2.8 }, -- life ring. ASSUMED(15.40): the chance
		{ "zaoan shoes", chance = 1.4 }, -- ASSUMED(15.40): the chance
		{ "lizard scale", chance = 0.99 }, -- ASSUMED(15.40): the chance
	},

	resists = { earth = 100, fire = 55 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 100 } },
		{ element = "earth", damage = { 100, 250 }, chance = 15, range = 7, effect = "small plants", missile = "small earth" },
		{ over_time = { condition = "poison", total = 300, every = 4 }, chance = 15, range = 7, missile = "poison" },
		{ element = "fire", damage = { 0, 500 }, chance = 18, range = 7, radius = 2, effect = "fire area", missile = "fire", aim = "target" },
	},

	armor = 22, defense = 22, mitigation = 1.22,
	defenses = {
		{ heals = { 200, 300 }, chance = 30, effect = "blue magic" },
		{ invisible = 5, chance = 10, effect = "blue magic" },
	},

	summons = {
		most = 5,
		{ "Dragon Hatchling", every = 2, chance = 20, most = 2 },
		{ "Fire Elemental", every = 2, chance = 20, most = 3 },
	},
})
