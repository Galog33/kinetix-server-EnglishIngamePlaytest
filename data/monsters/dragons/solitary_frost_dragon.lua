-- ASSUMED(15.40): how often each attack comes, like the Frost Dragon.
monster("Solitary Frost Dragon", {
	description = "a solitary frost dragon",
	health = 1800, experience = 2100, speed = 106,
	outfit = { look = 248 },
	race = "undead",
	corpse = 7091,
	prey = false,

	flees_below = 250, avoids = { "energy" },

	says = {
		"YOU WILL FREEZE!",
		"ZCHHHHH!",
		"I am so cool.",
		"Chill out!",
	},

	resists = { physical = 5, earth = 100, fire = 100, ice = 100, death = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 220 } },
		{ element = "physical", damage = { 0, 200 }, chance = 15, range = 7, effect = "small clouds", missile = "ice" },
		{ element = "life drain", damage = { 0, 380 }, chance = 14, length = 8, spread = 3, effect = "small clouds" },
		{ slows = { by = 0.3, lasts = 5 }, chance = 10, radius = 5, effect = "stun" },
		{ element = "ice", damage = { 0, 240 }, chance = 16, range = 7, radius = 3, effect = "ice area", missile = "ice", aim = "target" },
		{ element = "ice", damage = { 0, 120 }, chance = 16, radius = 3, effect = "ice area" },
	},

	armor = 38, defense = 38, mitigation = 1.69,
	defenses = {
		{ heals = { 150, 200 }, chance = 15, effect = "blue magic" },
		{ hastens = { by = 0.3, lasts = 5 }, chance = 12, effect = "red magic" },
	},
})
