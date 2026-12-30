-- ASSUMED(15.40): how it attacks, its speed, armor.
monster("Lord Retro", {
	description = "Lord Retro",
	health = 2500, experience = 0, speed = 110,
	outfit = { look = 1469 },
	prey = false,

	boss = { number = 2141, rank = "archfoe" },

	flees_below = 1000,

	says = {
		"THE PRINCESS IS MINE ALONE!",
		"I'll make you all outdated!",
		"My daughter Nostalgia will avenge me!",
		"I will reset this game and Tibia 1.0 wrill rule!",
		"One retro version to rule them all!",
		"One day Lord Retro will rule!",
	},

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ice = 100, holy = 100, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 150 } },
	},

	armor = 30, defense = 30,
})
