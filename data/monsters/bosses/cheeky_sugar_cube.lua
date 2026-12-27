-- Called by Sugar Daddy, only runs around and does not fight.
-- ASSUMED(15.40): the hit points (reports say that the second tick of a fire field kills it), the outfit and the resistances.
monster("Cheeky Sugar Cube", {
	health = 30, experience = 0, speed = 240,
	outfit = { look = 1753 },
	race = "undead",
	pushes_items = false, pushes_creatures = false,

	retarget = { every = 4, chance = 20 },
	prefers = { nearest = 100 },
	flees_below = 30,

	immune = { "invisibility" },

	defenses = {
		{ hastens = { by = 0.26, lasts = 4 }, chance = 30, effect = "red magic" },
	},
})
