-- ASSUMED(15.40): how often each attack comes, its armor, like the Chikhaton.
monster("Anmothra", {
	description = "Anmothra",
	health = 7000, experience = 15000, speed = 100,
	outfit = { look = 363 },
	corpse = 11319,
	pushes_items = false, prey = false,

	boss = { number = 646, rank = "nemesis" },

	says = {
		"Sanguis meus et anima mea in gratiam illorum quas diligo.",
		"And death for those who do not see.",
	},

	loot = {
		{ "talon", chance = 5.8 }, -- ASSUMED(15.40): the chance
	},

	resists = { energy = 25, earth = -10, fire = 100, holy = 10, death = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 100, 170 } },
		{ element = "fire", damage = { 100, 250 }, chance = 18, length = 5, spread = 3, effect = "fire area" },
	},

	armor = 35, defense = 35,
})
