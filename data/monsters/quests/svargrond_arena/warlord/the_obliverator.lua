monster("The Obliverator", {
	description = "The Obliverator",
	health = 9020, experience = 6000, speed = 140,
	outfit = { look = 35 },
	race = "fire",
	corpse = 7349,
	pushes_creatures = false,

	retarget = false,
	steady = 95,
	avoids = { "energy", "poison" },

	says = { "I am the test that you won't pass!" },
	shouts = { "NO ONE WILL BEAT ME" },

	resists = { energy = 50, fire = 100, holy = -1, death = 1 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 700 } },
		{ element = "fire", damage = { 100, 250 }, every = 1, chance = 20, range = 5, radius = 7, effect = "fire area", missile = "fire", aim = "target" },
		{ element = "energy", damage = { 200, 500 }, every = 3, chance = 30, length = 8, effect = "energy hit" },
	},

	armor = 40, defense = 45,
	defenses = {
		{ heals = { 50, 200 }, every = 4, chance = 5, effect = "blue magic" },
	},

	summons = {
		most = 3,
		{ "fire elemental", chance = 50 },
	},
})
