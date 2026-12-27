monster("Cursed Gladiator", {
	health = 435, experience = 215, speed = 85,
	outfit = { look = 100 },
	race = "undead",
	corpse = 7349,
	pushes_creatures = false,

	retarget = false,
	steady = 95,
	avoids = { "fire", "energy", "poison" },

	says = { "Death where are you?", "Slay me, end my curse.", "Freee meeee!" },

	resists = { earth = 20, fire = -5 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 150 } },
		{ element = "life drain", damage = { 0, 50 }, every = 4, chance = 50, range = 5, radius = 1, effect = "red magic", aim = "target" },
	},

	armor = 25, defense = 25,
})
