monster("Feeble Glooth Horror", {
	description = "feeble glooth horror",
	health = 5000, experience = 245, speed = 100,
	outfit = { look = 677 },
	race = "venom",

	retarget = false,
	flees_below = 200,
	avoids = { "fire", "energy", "poison" },
	events = { "GloothHorror" },

	resists = { energy = 10, earth = 100, fire = -20, ["life drain"] = 100, ice = 15, death = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 110, attack = 50 },
	},

	armor = 15, defense = 25,
	defenses = {
		{ heals = { 500, 600 }, chance = 15, effect = "green magic" },
	},
})
