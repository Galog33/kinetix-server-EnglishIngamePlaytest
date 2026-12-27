monster("The Red Knight", {
	health = 250000, experience = 0, speed = 250,
	outfit = { look = 1223, head = 94, body = 38, legs = 94, feet = 76, addons = 3 },
	race = "venom",
	corpse = 36434,

	prefers = { nearest = 100 },

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ["life drain"] = 100, ["mana drain"] = 100, ice = 100, holy = 100, death = 100 },
	absorbs = { earth = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 200, 1000 } },
		{ element = "earth", damage = { 400, 1000 }, chance = 15, length = 7, spread = 3, effect = "poison area" },
	},

	armor = 78, defense = 25,
	defenses = {
		{ heals = { 150, 950 }, chance = 50, effect = "blue magic" },
	},
})
