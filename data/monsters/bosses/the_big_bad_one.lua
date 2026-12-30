-- ASSUMED(15.40): how often each attack comes, its speed, armor, like the War Wolf.
monster("The Big Bad One", {
	description = "The Big Bad One",
	health = 300, experience = 170, speed = 132,
	outfit = { look = 3 },
	corpse = 6009,
	prey = false,

	boss = { number = 423, rank = "nemesis" },

	loot = {
		{ 3582, chance = 27, count = 2 }, -- ham. ASSUMED(15.40): the chance
		{ "meat", chance = 25, count = 4 }, -- ASSUMED(15.40): the chance
		{ "wolf paw", chance = 4.7, count = 2 }, -- ASSUMED(15.40): the chance
		{ 7394, chance = 0.19 }, -- wolf trophy. ASSUMED(15.40): the chance
	},

	resists = { earth = 40, ice = -10, holy = 10, death = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 100 } },
	},

	armor = 8, defense = 8, mitigation = 0.64,
	defenses = {
		{ heals = { 1, 15 }, chance = 15, effect = "blue magic" },
	},

	summons = {
		most = 2,
		{ "Wolf", every = 2, chance = 20, most = 2 },
	},
})
