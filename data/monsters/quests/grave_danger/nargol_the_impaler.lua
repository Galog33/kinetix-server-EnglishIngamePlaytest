monster("Nargol The Impaler", {
	health = 250000, experience = 0, speed = 250,
	outfit = { look = 1222, legs = 94, addons = 3 },
	race = "venom",
	reward_boss = true,

	prefers = { nearest = 100 },
	events = { "nargol_death" },

	resists = { earth = 100, fire = -20, death = 100 },
	absorbs = { earth = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 800, 1200 } },
		{ element = "earth", damage = { 1000, 1200 }, every = 6, chance = 56, length = 7, spread = 5, effect = "poison area" },
		{ element = "life drain", damage = { 700, 900 }, every = 5, chance = 70, length = 7, effect = "death area" },
	},

	armor = 78, defense = 25,
	defenses = {
		{ heals = { 350, 950 }, chance = 55, effect = "blue magic" },
	},
})
