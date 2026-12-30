-- ASSUMED(15.40): how it attacks, its speed, armor, like the Juggernaut.
monster("Moonspawn Juggernaut", {
	description = "Moonspawn Juggernaut",
	health = 60000, experience = 10000, speed = 170,
	outfit = { look = 1972 },
	race = "venom",
	corpse = 54438,
	prey = false,

	says = {
		"<Druuuhhh>",
		"<Gloooosh>",
		"<Krrrshhhh>",
	},

	resists = { energy = 15, earth = 100, fire = -5, ice = 15, holy = -5, death = 35 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 900 } },
		{ element = "earth", damage = { 400, 900 }, chance = 16, range = 7, radius = 3, effect = "poison area", missile = "poison", aim = "target" },
		{ element = "physical", damage = { 400, 900 }, chance = 14, length = 5, spread = 3, effect = "groundshaker" },
	},

	armor = 70, defense = 70, mitigation = 3.08,
})
