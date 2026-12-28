-- ASSUMED(15.40): its hit points. It bursts in `scripts/fights/rotten_blood.lua`.
monster("Mushroom", {
	description = "a Mushroom",
	health = 10000, experience = 0, speed = 0,
	outfit = { look = 1773 },
	race = "undead",

	retarget = false,
	prefers = {},

	immune = { "paralysis", "outfit", "invisibility", "bleeding" },

	defense = 65,
})
