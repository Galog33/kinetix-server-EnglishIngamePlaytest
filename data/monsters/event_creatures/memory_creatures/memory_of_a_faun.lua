monster("Memory of a Faun", {
	health = 3500, experience = 1600, speed = 105,
	outfit = { look = 980, head = 81, body = 115, legs = 114, feet = 81 },
	corpse = 25815,
	pushes_creatures = false,

	flees_below = 20,

	loot = {
		{ "gold coin", chance = 100, count = 140 },
		{ "strong health potion", chance = 18.5, count = 2 },
		{ "prismatic quartz", chance = 12.7 },
		{ "dark mushroom", chance = 12.1 },
		{ "small enchanted sapphire", chance = 11.7, count = 2 },
		{ "great health potion", chance = 9.38 },
		{ "cave turnip", chance = 7.45, count = 4 },
		{ "panpipes", chance = 5.52 },
		{ "goat grass", chance = 5.155 },
		{ 37531, chance = 5.155 }, -- candy floss
		{ "small stone", chance = 3.17, count = 3 },
		{ "special fx box", chance = 1.38 },
		{ "bottle of champagne", chance = 0.829 },
		{ 5792, chance = 0.415 }, -- die
		{ "mandrake", chance = 0.05 },
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 100 } },
		{ element = "earth", damage = { 50, 115 }, chance = 15, range = 7, effect = "poison area", missile = "poison" },
		{ drunk = 25, chance = 11, length = 4, spread = 2, effect = "purple sound" },
		{ element = "physical", damage = { 0, 100 }, chance = 30, range = 7, missile = "leafstar" },
	},

	armor = 45, defense = 45, mitigation = 2.07,
	defenses = {
		{ heals = { 75, 90 }, chance = 15, effect = "blue magic" },
	},
})
