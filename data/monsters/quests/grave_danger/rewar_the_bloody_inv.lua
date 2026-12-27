monster("Rewar The Bloody Inv", {
	name = "Rewar The Bloody",
	health = 250000, experience = 0, speed = 250,
	outfit = { look = 633, head = 79, body = 94, legs = 57, addons = 3 },
	race = "venom",

	prefers = { nearest = 100 },
	events = { "rewar_the_bloody" },

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ["life drain"] = 100, ["mana drain"] = 100, drown = 100, ice = 100, holy = 100, death = 100 },
	absorbs = { earth = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 800, 1200 } },
		{ element = "drown", damage = { 700, 800 }, every = 3, chance = 46, length = 7, spread = 5, effect = "bubbles" },
		{ element = "life drain", damage = { 700, 900 }, every = 5, chance = 70, length = 7, effect = "red magic" },
		{ element = "earth", damage = { 700, 800 }, every = 6, chance = 46, length = 7, spread = 5, effect = "poison area" },
	},

	armor = 78, defense = 25,
	defenses = {
		{ heals = { 900, 1000 }, chance = 54, effect = "blue magic" },
	},
})
