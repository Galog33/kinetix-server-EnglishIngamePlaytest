-- ASSUMED(15.40): how often each attack comes, its health, speed, armor, like the Insectoid Worker.
monster("Mindmasher (Weak)", {
	description = "a mindmasher (weak)",
	health = 300, experience = 0, speed = 120,
	outfit = { look = 403 },
	race = "venom",
	corpse = 12525,
	prey = false,

	resists = { physical = 5, energy = -5, earth = 100, fire = -10, ice = -10 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 30 } },
	},

	armor = 30, defense = 30, mitigation = 1.44,
})
