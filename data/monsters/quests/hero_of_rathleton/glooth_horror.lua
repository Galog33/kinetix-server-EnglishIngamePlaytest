monster("Glooth Horror", {
	description = "glooth horror",
	health = 15000, experience = 900, speed = 100,
	outfit = { look = 677 },
	race = "venom",

	retarget = false,
	flees_below = 200,
	avoids = { "poison" },
	events = { "GloothHorror" },

	resists = { energy = 10, earth = 100, fire = -20, ["life drain"] = 100, ice = 15, death = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 110, attack = 100 },
		{ element = "death", damage = { 300, 700 }, chance = 9, length = 8, effect = "death area" },
		{ drunk = 15, chance = 8, radius = 8, effect = "poison hit" },
	},

	armor = 15, defense = 25,
	defenses = {
		{ heals = { 400, 700 }, chance = 15, effect = "green magic" },
	},
})
