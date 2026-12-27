monster("Bound Astral Power", {
	health = 70000, experience = 0, speed = 175,
	outfit = { look = 879 },
	race = "venom",

	retarget = { every = 2, chance = 20 },
	events = { "BoundAstralPowerDeath" },

	resists = { physical = 45, energy = 30, earth = 40, fire = 40, ice = 45, death = 35 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 100, attack = 50 },
		{ element = "energy", damage = { 400, 500 }, chance = 15, length = 6, spread = 2, effect = "energy hit" },
		{ element = "energy", damage = { 300, 450 }, chance = 15, radius = 5, effect = "energy area", missile = "energy", aim = "target" },
	},

	armor = 50, defense = 50,
})
