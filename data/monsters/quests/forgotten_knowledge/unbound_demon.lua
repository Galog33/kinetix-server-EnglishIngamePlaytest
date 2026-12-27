monster("Unbound Demon", {
	health = 8200, experience = 5000, speed = 128,
	outfit = { look = 35 },
	race = "fire",
	corpse = 5995,

	retarget = { every = 2, chance = 10 },
	prefers = { nearest = 100 },

	resists = { physical = 25, energy = 50, earth = 40, fire = 100, ["life drain"] = 100, drown = 100, ice = -12, holy = -12, death = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 520 } },
		{ element = "mana drain", damage = { 0, 120 }, chance = 10, range = 7 },
		{ element = "fire", damage = { 150, 250 }, chance = 20, range = 7, radius = 7, effect = "fire area", missile = "fire", aim = "target" },
		{ leaves = "fire field", chance = 10, range = 7, radius = 1, missile = "fire", aim = "target" },
		{ element = "life drain", damage = { 300, 490 }, chance = 10, length = 8, effect = "purple energy" },
		{ element = "energy", damage = { 210, 300 }, chance = 10, range = 1, missile = "energy" },
		{ slows = { by = 0.7, lasts = 30 }, chance = 15, radius = 1, effect = "red magic", aim = "target" },
	},

	armor = 44, defense = 55, mitigation = 1.74,
	defenses = {
		{ heals = { 180, 250 }, chance = 15, effect = "blue magic" },
		{ hastens = { by = 0.32, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
