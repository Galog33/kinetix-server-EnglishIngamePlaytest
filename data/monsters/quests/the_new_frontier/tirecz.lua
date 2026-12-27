monster("Tirecz", {
	description = "Tirecz",
	health = 25000, experience = 6000, speed = 110,
	outfit = { look = 334 },
	pushes_creatures = false,

	retarget = { every = 5, chance = 8 },
	events = { "TireczDeath" },

	says = { "Hissss!" },

	resists = { physical = 10, energy = 30, earth = 30, fire = 50, ice = 30, holy = 30, death = 30 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 72, attack = 100 },
		{ invisible = 10, chance = 25, effect = "fire area" },
		{ element = "fire", damage = { 120, 460 }, chance = 25, effect = "fire area", missile = "fire" },
		{ element = "physical", damage = { 0, 290 }, chance = 10, radius = 3, effect = "blocked hit" },
		{ element = "energy", damage = { 80, 345 }, every = 3, chance = 30, length = 8, spread = 3, effect = "energy hit" },
		{ element = "physical", damage = { 200, 370 }, chance = 15, radius = 7, effect = "blocked hit" },
	},

	armor = 16, defense = 19,
})
