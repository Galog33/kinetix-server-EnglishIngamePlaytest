-- ASSUMED(15.40): how often each attack comes, its armor, like the Hydra.
monster("Cave Hydra", {
	description = "a cave hydra",
	health = 2350, experience = 2100, speed = 180,
	outfit = { look = 121 },
	corpse = 6048,
	pushes_items = false, prey = false,

	flees_below = 300,

	resists = { physical = -5, energy = -10, earth = 100, ice = 50, holy = 30 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 270 } },
		{ element = "earth", damage = { 60, 320 }, chance = 16, length = 6, spread = 3, effect = "green rings" },
		{ slows = { by = 0.5, lasts = 5 }, chance = 10, radius = 4, effect = "stun" },
		{ element = "ice", damage = { 100, 250 }, chance = 14, range = 7, radius = 2, effect = "ice area", missile = "ice", aim = "target" },
	},

	armor = 27, defense = 27, mitigation = 1.87,
	defenses = {
		{ heals = { 260, 407 }, chance = 15, effect = "blue magic" },
	},
})
