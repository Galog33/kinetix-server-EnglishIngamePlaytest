-- ASSUMED(15.40): its numbers; its look is the one on TibiaWiki.
monster("Fear", {
	health = 20000, experience = 0, speed = 190,
	outfit = { look = 246 },
	race = "undead",
	pushes_creatures = false,

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 900 } },
		{ element = "earth", damage = { 400, 900 }, chance = 25, radius = 3, effect = "poison hit" },
	},

	armor = 60, defense = 60,
})
