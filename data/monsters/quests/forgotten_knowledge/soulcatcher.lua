monster("Soulcatcher", {
	health = 50000, experience = 320, speed = 0,
	outfit = { item = 11053 },
	race = "undead",
	pushes_creatures = false,

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },
	events = { "SoulcatcherSummon" },

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ element = "life drain", damage = { 300, 400 }, chance = 25, radius = 3, effect = "red magic" },
	},

	armor = 50, defense = 50, mitigation = 0.51,
	defenses = {
		{ "soulcatcher summon", chance = 10 },
		{ heals = { 100, 145 }, chance = 25, effect = "burning" },
	},
})
