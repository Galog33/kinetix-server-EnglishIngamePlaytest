monster("Phantasm Summon", {
	name = "Phantasm",
	health = 65, experience = 1, speed = 170,
	outfit = { look = 241 },
	race = "undead",
	corpse = 6343,

	prefers = { nearest = 100 },
	avoids = { "fire", "energy" },

	says = {
		"Oh my, you forgot to put your pants on!",
		"Weeheeheeheehee!",
		"Its nothing but a dream.",
		"Dream a little dream with me!",
		"Give in.",
	},

	resists = { physical = 100, energy = -10, earth = 100, fire = -10, ["life drain"] = 100, ice = 20, holy = -10, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 50 } },
		{ element = "death", damage = { 50, 80 }, chance = 15, range = 7, effect = "small clouds", missile = "sudden death" },
		{ element = "mana drain", damage = { 5, 80 }, chance = 10, radius = 3, effect = "yellow rings" },
		{ "phantasm drown", chance = 10 },
		{ drunk = 6, chance = 5, radius = 5, effect = "red magic" },
	},

	defenses = {
		{ heals = { 40, 65 }, chance = 30, effect = "blue magic" },
		{ hastens = { by = 0.5, lasts = 6 }, chance = 10, effect = "red magic" },
		{ invisible = 10, chance = 25, effect = "blue magic" },
	},
})
