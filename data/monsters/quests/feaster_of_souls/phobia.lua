-- ASSUMED(15.40): its numbers; its look is the one on TibiaWiki.
monster("Phobia", {
	health = 10000, experience = 0, speed = 220,
	outfit = { look = 219 },
	race = "venom",

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 800 }, over_time = { condition = "poison", total = 100, every = 4 } },
	},

	armor = 50, defense = 50,
})
