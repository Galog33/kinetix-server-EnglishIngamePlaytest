monster("Cublarc The Plunderer", {
	description = "Cublarc The Plunderer",
	health = 400, experience = 400, speed = 105,
	outfit = { look = 342 },
	corpse = 10337,
	reward_boss = true,

	boss = { number = 634, rank = "nemesis" },

	distance = 4,
	avoids = { "fire", "energy", "poison" },

	says = { "Orc arga Huummmak!" },

	loot = {
		{ "gold coin", chance = 53.5, count = 78 },
		{ "meat", chance = 23.39 },
		{ "orcish axe", chance = 19.35 },
		{ "shaggy tail", chance = 13.7 },
		{ "orc leather", chance = 8.1 }, -- ASSUMED(15.40): the chance
		{ "disgusting trophy", chance = 4.84 },
		{ "bow", chance = 3.23 },
		{ "orc tooth", chance = 2.42 },
		{ "silkweaver bow", chance = 2.42 },
		{ "crossbow", chance = 1.61 },
	},

	resists = { physical = -30, energy = 5, earth = -5, holy = 10, death = -10 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 130 } },
		{ element = "physical", damage = { 0, 85 }, chance = 50, range = 7, missile = "onyx arrow" },
		-- poison
		{ over_time = { condition = "poison", total = 8, every = 2 }, chance = 11, effect = "poison area" },
	},

	armor = 25, defense = 25,
	defenses = {
		{ hastens = { by = 0.35, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
