monster("Unbeatable Dragon", {
	health = 1900, experience = 0, speed = 100,
	outfit = { look = 39 },
	illusionable = true,

	retarget = { every = 2, chance = 5 },

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ice = 100, holy = 100, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 50, attack = 82 },
		{ element = "fire", damage = { 100, 200 }, chance = 17, range = 7, radius = 4, effect = "fire area", missile = "fire", aim = "target" },
		{ element = "fire", damage = { 150, 230 }, chance = 17, length = 8, spread = 3, effect = "fire area" },
	},

	armor = 32, defense = 48,
	defenses = {
		{ heals = { 55, 95 }, chance = 25, effect = "blue magic" },
	},
})
