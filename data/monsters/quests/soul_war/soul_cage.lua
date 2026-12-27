monster("Soul Cage", {
	health = 100000, experience = 100000, speed = 0,
	outfit = { look = 863 },
	race = "undead",
	pushes_items = false, pushes_creatures = false,

	retarget = false,
	prefers = {},
	events = { "SoulCageDeath", "SoulCageHealthChange" },

	immune = { "invisibility" },

	armor = 100, defense = 80,
	defenses = {
		{ "heal malice", chance = 90 },
	},
})
