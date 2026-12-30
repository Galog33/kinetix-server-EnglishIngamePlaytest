monster("Noble Lion", {
	health = 1000, experience = 400, speed = 115,
	outfit = { look = 570 },
	corpse = 21863,
	illusionable = true, pushes_creatures = false, prey = false,

	bestiary = {
		number = 1118, class = "mammal", kills = { 50, 500, 1000 }, points = 25, stars = 3, occurrence = "uncommon",
		places = "Lion's Rock temple.",
	},

	avoids = { "energy" },

	says = { "Groarrrr! Rwarrrr" },

	loot = {
		{ 3031, count = 68 }, -- gold coin
		{ 3577, chance = 25 }, -- meat
		{ 3582, chance = 25 }, -- ham
		{ 9691, chance = 20 }, -- lion's mane
	},

	resists = { physical = 5, earth = 20, fire = 20, holy = 50, death = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 70, attack = 40 },
	},

	armor = 27, defense = 26, mitigation = 1.61,
	defenses = {
		{ hastens = { by = 0.25, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
