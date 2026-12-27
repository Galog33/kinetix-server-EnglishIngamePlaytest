monster("Malicious Soul", {
	health = 25000, experience = 25000, speed = 120,
	outfit = { look = 1268, body = 81, addons = 1 },
	race = "undead",
	pushes_creatures = false,

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 100, 500 } },
		{ element = "earth", damage = { 150, 550 }, every = 1.7, chance = 15, radius = 3, effect = "poison hit", missile = "envenomed arrow", aim = "target" },
		{ element = "energy", damage = { 150, 550 }, every = 1.7, chance = 25, length = 4, effect = "energy hit" },
		{ element = "death", damage = { 150, 550 }, every = 1.7, chance = 35, radius = 3, effect = "death area" },
	},

	armor = 79, defense = 40,
})
