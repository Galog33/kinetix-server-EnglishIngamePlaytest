monster("Memory of a Hero", {
	health = 3850, experience = 1750, speed = 140,
	outfit = { look = 73 },
	corpse = 18134,

	prefers = { nearest = 80, weakest = 10, most_harmful = 10 },

	loot = {
		{ "gold coin", chance = 87.9, count = 80 },
		{ 2815, chance = 49.3 }, -- scroll
		{ "red rose", chance = 20.45 },
		{ "grapes", chance = 19.85 },
		{ "bow", chance = 13 },
		{ "sniper arrow", chance = 11.4, count = 4 },
		{ "meat", chance = 8.2, count = 3 },
		{ "green tunic", chance = 8 },
		{ "wedding ring", chance = 4.91 },
		{ 3003, chance = 2.19 }, -- rope
		{ "bottle of champagne", chance = 2.006 },
		{ "two handed sword", chance = 1.5 },
		{ "scarf", chance = 0.93 },
		{ "war hammer", chance = 0.87 },
		{ "great health potion", chance = 0.72 },
		{ "fire sword", chance = 0.55 },
		{ "might ring", chance = 0.465 },
		{ 2949, chance = 0.465 }, -- lyre
		{ "piggy bank", chance = 0.08 },
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 170 } },
		{ element = "physical", damage = { 0, 120 }, chance = 20, range = 7, missile = "arrow" },
	},

	armor = 40, defense = 40, mitigation = 2.39,
	defenses = {
		{ heals = { 200, 250 }, chance = 20, effect = "blue magic" },
	},
})
