monster("Security Golem", {
	health = 6500, experience = 0, speed = 100,
	outfit = { look = 326 },
	race = "venom",
	corpse = 9092,

	resists = { energy = -50, earth = 50, fire = 15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 550 } },
		{ element = "energy", damage = { 100, 440 }, chance = 20, length = 6, spread = 4, effect = "purple energy" },
		{ element = "energy", damage = { 100, 320 }, chance = 20, length = 7, spread = 8, effect = "energy area" },
	},

	armor = 40, defense = 40,
})
