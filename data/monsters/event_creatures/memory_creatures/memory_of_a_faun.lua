monster("Memory of a Faun", {
	health = 3500, experience = 1600, speed = 105,
	outfit = { look = 980, head = 81, body = 115, legs = 114, feet = 81 },
	corpse = 25815,
	pushes_creatures = false,

	flees_below = 20,

	loot = {
		{ "gold coin", chance = 30, count = 140 },
		{ "prismatic quartz", chance = 0.719 },
		{ "strong health potion", chance = 6.8, count = 2 },
		{ "small stone", chance = 0.492, count = 3 },
		{ "dark mushroom", chance = 0.719 },
		{ "small enchanted sapphire", chance = 0.492, count = 2 },
		{ "goat grass", chance = 5.155 },
		{ "panpipes", chance = 0.172 },
		{ "cave turnip", chance = 55, count = 4 },
		{ 37531, chance = 5.155 }, -- candy floss
		{ "bottle of champagne", chance = 5.155 },
		{ "mandrake", chance = 0.05 },
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 100 } },
		{ element = "earth", damage = { 50, 115 }, chance = 15, range = 7, effect = "poison area", missile = "poison" },
		{ drunk = 25, chance = 11, length = 4, spread = 2, effect = "purple sound" },
		{ element = "physical", damage = { 0, 100 }, chance = 30, range = 7, missile = "leafstar" },
	},

	armor = 45, defense = 45, mitigation = 1.3,
	defenses = {
		{ heals = { 75, 90 }, chance = 15, effect = "blue magic" },
	},
})
