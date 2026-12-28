-- ASSUMED(15.40): the look and the numbers. The official one was never measured
-- by players; what is known is that twenty to thirty of them come together.
monster("Death Reaper", {
	health = 2500, experience = 0, speed = 100,
	outfit = { look = 300 },

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 400 } },
	},

	armor = 30, defense = 30,
})
