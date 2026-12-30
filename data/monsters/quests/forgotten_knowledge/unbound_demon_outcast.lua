monster("Unbound Demon Outcast", {
	health = 6900, experience = 6200, speed = 150,
	outfit = { look = 590 },
	race = "fire",
	corpse = 20215,

	prefers = { nearest = 100 },

	resists = { physical = 15, energy = -8, earth = 40, fire = 100, ice = 5, holy = -6, death = 30 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 400 } },
		{ element = "energy", damage = { 250, 450 }, chance = 10, length = 6, effect = "purple energy" },
		{ element = "energy", damage = { 350, 550 }, chance = 10, length = 8, effect = "yellow energy" },
		{ element = "energy", damage = { 100, 250 }, chance = 20, radius = 3, effect = "energy hit", aim = "target" },
		{ "demon outcast skill reducer", chance = 10, range = 5 },
		{ element = "mana drain", damage = { 80, 150 }, chance = 10, radius = 4, effect = "green magic" },
	},

	armor = 49, defense = 40, mitigation = 2.55,
	defenses = {
		{ heals = { 250, 425 }, chance = 15, effect = "blue magic" },
	},

	summons = {
		most = 2,
		{ "energy elemental", chance = 10 },
	},
})
