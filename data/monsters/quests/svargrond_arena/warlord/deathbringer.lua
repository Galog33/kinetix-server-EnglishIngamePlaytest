monster("Deathbringer", {
	description = "Deathbringer",
	health = 8440, experience = 5100, speed = 150,
	outfit = { look = 231 },
	race = "undead",
	corpse = 7349,
	pushes_creatures = false,

	retarget = false,
	steady = 95,
	avoids = { "energy" },

	says = { "I will eat your soul!" },
	shouts = { "YOU FOOLS WILL PAY!", "YOU ALL WILL DIE!", "DEATH, DESTRUCTION!" },

	resists = { energy = -10, earth = 100, fire = 100, ["life drain"] = 100, ice = 100, holy = -10, death = 100 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 465 } },
		{ element = "fire", damage = { 80, 120 }, every = 1, chance = 10, range = 7, radius = 4, effect = "fire area", missile = "fire", aim = "target" },
		{ element = "fire", damage = { 300, 450 }, every = 3, chance = 17, length = 8, spread = 3, effect = "fire area" },
		{ element = "earth", damage = { 300, 450 }, chance = 12, length = 8, spread = 3, effect = "poison area" },
		{ element = "life drain", damage = { 80, 100 }, chance = 10, radius = 6, effect = "poff" },
		{ element = "life drain", damage = { 80, 150 }, every = 3, chance = 25, range = 7, effect = "red magic" },
	},

	armor = 15, defense = 15,
})
