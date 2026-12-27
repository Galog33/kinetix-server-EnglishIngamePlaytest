monster("Orc Sambackpack", {
	name = "Orc",
	health = 70, experience = 25, speed = 75,
	outfit = { look = 5 },
	corpse = 5966,
	mana = 300, pushes_items = false, pushes_creatures = false,

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 15,
	avoids = { "fire", "energy", "poison" },

	says = { "Grak brrretz!", "Grow truk grrrrr.", "Prek tars, dekklep zurk." },

	loot = {
		{ "gold coin", chance = 84.81, count = 14 },
		{ "old and used backpack" },
		{ "sabre", chance = 5.85 },
		{ "axe", chance = 4.96 },
		{ "studded helmet", chance = 2.95 },
		{ "studded armor", chance = 7.86 },
		{ "studded shield", chance = 7.3 },
		{ "meat", chance = 10.16 },
		{ "orc tooth", chance = 0.21 },
		{ "orc leather", chance = 0.59 },
		{ 23986, chance = 1 }, -- heavy old tome
	},

	resists = { energy = 20, earth = -10, holy = 10, death = -5 },

	attacks = {
		{ "melee", damage = { 0, 35 } },
	},

	armor = 10, defense = 10,
})
