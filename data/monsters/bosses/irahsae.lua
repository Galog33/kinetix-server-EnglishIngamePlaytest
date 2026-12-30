-- ASSUMED(15.40): how often each attack comes, its speed, armor, like the Chikhaton.
monster("Irahsae", {
	description = "Irahsae",
	health = 35000, experience = 25000, speed = 110,
	outfit = { look = 359 },
	corpse = 11319,
	prey = false,

	boss = { number = 650, rank = "nemesis" },

	avoids = { "energy", "poison" },

	says = {
		"Scientia potentia est.",
		"How furious would YOU be after having been trapped for ages?",
		"My anger is unmatched!",
	},

	loot = {
		{ "talon", chance = 5.8 }, -- ASSUMED(15.40): the chance
	},

	resists = { physical = 50, fire = 100, ice = 20, death = -20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 600 } },
		{ element = "physical", damage = { 0, 100 }, chance = 15, range = 7, effect = "white sound", missile = "small stone" },
		{ slows = { by = 0.4, lasts = 5 }, chance = 10, radius = 5, effect = "stun" },
		{ element = "physical", damage = { 0, 100 }, chance = 15, length = 5, spread = 3, effect = "small clouds" },
		{ element = "death", damage = { 0, 300 }, chance = 15, range = 7, effect = "death area", missile = "sudden death" },
		{ leaves = "energy field", chance = 10, range = 7, radius = 2, missile = "energy", aim = "target" },
	},

	armor = 35, defense = 35,
	defenses = {
		{ heals = { 300, 500 }, chance = 30, effect = "blue magic" },
	},
})
