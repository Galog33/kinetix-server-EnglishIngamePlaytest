-- Called by Sugar Daddy, only runs around and does not fight.
-- ASSUMED(15.40): the hit points (reports say that the second tick of a fire field kills it), the outfit and the resistances.
monster("Truffle Worker", {
	health = 30, experience = 0, speed = 240,
	outfit = { look = 1751 },
	race = "undead",
	pushes_items = false, pushes_creatures = false,

	retarget = { every = 4, chance = 20 },
	prefers = { nearest = 100 },
	flees_below = 30,

	immune = { "invisibility" },

	attacks = {
		{ drunk = 5, chance = 20, range = 7, effect = "stun" },
	},
})
