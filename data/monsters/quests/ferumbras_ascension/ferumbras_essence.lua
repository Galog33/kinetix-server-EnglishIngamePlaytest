monster("Ferumbras Essence", {
	description = "ferumbras essence",
	health = 35000, experience = 0, speed = 100,
	outfit = { look = 294 },
	race = "undead",
	corpse = 9591,
	pushable = true, attackable = false, pushes_creatures = false,

	retarget = { every = 2, chance = 9 },
	events = { "FerumbrasEssenceImmortal" },

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ element = "life drain", damage = { 130, 270 }, chance = 15, range = 1, effect = "red magic" },
		{ element = "mana drain", damage = { 110, 270 }, chance = 15, radius = 9, effect = "blue magic" },
	},

	armor = 10, defense = 15,
	defenses = {
		{ hastens = { by = 0.24, lasts = 20 }, chance = 8, effect = "green magic" },
		{ heals = { 15, 25 }, chance = 11, effect = "blue magic" },
	},
})
