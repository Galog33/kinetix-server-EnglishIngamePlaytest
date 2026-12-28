-- ASSUMED(15.40): its look. What it does is in `scripts/fights/rotten_blood.lua`.
monster("Pillar of Dark Energy", {
	description = "a pillar of dark energy",
	health = 37500, experience = 0, speed = 0,
	outfit = { item = 43792 },
	race = "undead",
	pushes_items = false, pushes_creatures = false,

	retarget = false,
	prefers = {},

	immune = { "paralysis", "outfit", "invisibility", "bleeding" },

	defense = 65,
})
