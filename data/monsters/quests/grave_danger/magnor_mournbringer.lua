monster("Magnor Mournbringer", {
	health = 250000, experience = 0, speed = 250,
	outfit = { look = 1221, head = 95, feet = 95, addons = 3 },
	race = "venom",

	prefers = { nearest = 100 },
	events = { "magnor_death" },

	resists = { earth = 100, fire = -15, death = 100 },
	absorbs = { earth = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 200, 600 } },
		{ element = "energy", damage = { 1000, 1200 }, every = 4, chance = 70, length = 5, effect = "big clouds" },
		{ element = "energy", damage = { 400, 900 }, every = 3, chance = 50, length = 7, spread = 5, effect = "teleport" },
	},

	armor = 78, defense = 25,
	defenses = {
		{ heals = { 150, 950 }, chance = 54, effect = "blue magic" },
	},
})
