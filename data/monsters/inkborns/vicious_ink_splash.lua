-- ASSUMED(15.40): how it attacks and its armor, like the Ink Splash.
monster("Vicious Ink Splash", {
	description = "a vicious ink splash",
	health = 1950, experience = 0, speed = 190,
	outfit = { look = 1064 },
	race = "ink",
	corpse = 28601,
	prey = false,

	resists = { physical = 10, energy = -10, earth = 15, fire = -5, death = 15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 250 } },
		{ element = "death", damage = { 100, 350 }, chance = 18, range = 7, radius = 2, effect = "black blood", missile = "death", aim = "target" },
	},

	armor = 36, defense = 36,
})
