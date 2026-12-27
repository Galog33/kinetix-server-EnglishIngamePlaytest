monster("The Astral Source", {
	description = "the astral source",
	health = 150000, experience = 3000, speed = 0,
	outfit = { item = 24228 },
	race = "venom",
	reward_boss = true,

	events = { "AstralSource" },

	resists = { physical = 45, energy = -5, earth = 20, fire = 15, ice = 45, death = 25 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 330 } },
		{ element = "energy", damage = { 0, 500 }, chance = 15, range = 7, radius = 6, effect = "purple energy", missile = "energy ball", aim = "target" },
		{ element = "energy", damage = { 0, 500 }, chance = 15, range = 7, radius = 6, effect = "energy hit", missile = "energy", aim = "target" },
		{ element = "energy", damage = { 0, 400 }, chance = 15, length = 5, effect = "energy hit" },
		{ element = "mana drain", damage = { 200, 400 }, chance = 25, radius = 5, effect = "blue magic" },
	},

	armor = 50, defense = 50,
})
