monster("Aspect of Power", {
	health = 25000, experience = 0, speed = 175,
	outfit = { look = 1306 },
	race = "undead",
	corpse = 33949,

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100, weakest = 20, most_harmful = 30 },
	events = { "SoulWarAspectOfPowerDeath" },

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 100, 800 } },
		{ element = "earth", damage = { 400, 950 }, every = 1.7, chance = 15, radius = 3, effect = "poison hit", missile = "envenomed arrow", aim = "target" },
		{ element = "energy", damage = { 300, 850 }, every = 1.7, chance = 25, length = 4, effect = "energy hit" },
		{ element = "death", damage = { 700, 1550 }, every = 1.7, chance = 35, radius = 3, effect = "death area" },
	},

	armor = 40, defense = 40,
	defenses = {
		{ becomes = { monster = "Goshnar's Malice", lasts = 4 }, every = 4, chance = 30 },
		{ becomes = { monster = "Goshnar's Cruelty", lasts = 4 }, every = 4, chance = 30 },
		{ becomes = { monster = "Goshnar's Hatred", lasts = 4 }, every = 4, chance = 30 },
		{ becomes = { monster = "Goshnar's Spite", lasts = 4 }, every = 4, chance = 30 },
	},
})
