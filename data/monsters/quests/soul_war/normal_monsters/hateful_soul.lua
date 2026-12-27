monster("Hateful Soul", {
	health = 25000, experience = 5580, speed = 125,
	outfit = { look = 1268, body = 91, addons = 1 },
	race = "undead",
	corpse = 33793,
	illusionable = true,

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 100, 800 } },
		{ element = "earth", damage = { 400, 950 }, every = 1.7, chance = 15, radius = 3, effect = "poison hit", missile = "envenomed arrow", aim = "target" },
		{ element = "energy", damage = { 300, 850 }, every = 1.7, chance = 25, length = 4, effect = "energy hit" },
		{ element = "death", damage = { 700, 1550 }, every = 1.7, chance = 35, radius = 3, effect = "death area" },
	},

	armor = 82, defense = 40,
})
