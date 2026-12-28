-- ASSUMED(15.40): its numbers; its look is the one on TibiaWiki.
monster("Hunger Worm", {
	health = 30000, experience = 0, speed = 200,
	outfit = { look = 295 },
	race = "undead",
	-- Without a body, which would lie on the hole it leaves.
	pushes_creatures = false,

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1200 } },
		{ element = "earth", damage = { 600, 1200 }, chance = 30, radius = 4, effect = "biting plant" },
	},

	armor = 60, defense = 60,
})
