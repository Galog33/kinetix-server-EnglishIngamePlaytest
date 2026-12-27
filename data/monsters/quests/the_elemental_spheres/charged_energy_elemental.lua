monster("Charged Energy Elemental", {
	health = 500, experience = 450, speed = 135,
	outfit = { look = 293 },
	race = "undead",
	corpse = 8138,
	illusionable = true, pushes_creatures = false,

	retarget = { every = 20, chance = 15 },
	flees_below = 1, steady = 85,

	loot = {
		{ "gold coin", chance = 50, count = 100 },
		{ "gold coin", chance = 50, count = 22 },
		{ "flash arrow", chance = 6.25, count = 3 },
		{ "energy soil", chance = 2.063 },
	},

	resists = { physical = -5, energy = 100, fire = 100, ice = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 100 } },
		{ element = "energy", damage = { 100, 168 }, chance = 20, range = 6, radius = 4, effect = "purple energy", missile = "energy", aim = "target" },
		-- energy damage
		{ every = 1, chance = 15, radius = 3, effect = "yellow energy" }, -- it only shows; the file of Canary has a condition without damage
	},

	armor = 25, defense = 25,
	defenses = {
		{ heals = { 90, 150 }, chance = 15, effect = "blue magic" },
	},
})
