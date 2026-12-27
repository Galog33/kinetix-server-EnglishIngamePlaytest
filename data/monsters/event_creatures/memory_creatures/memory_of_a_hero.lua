monster("Memory of a Hero", {
	health = 3850, experience = 1750, speed = 140,
	outfit = { look = 73 },
	corpse = 18134,

	prefers = { nearest = 80, weakest = 10, most_harmful = 10 },

	loot = {
		{ "piggy bank", chance = 0.08 },
		{ 3003, chance = 2.19 }, -- rope
		{ "wedding ring", chance = 4.91 },
		{ "gold coin", chance = 59.5, count = 80 },
		{ "two handed sword", chance = 1.5 },
		{ "war hammer", chance = 0.87 },
		{ "fire sword", chance = 0.55 },
		{ "green tunic", chance = 8 },
		{ "meat", chance = 8.2, count = 3 },
		{ "grapes", chance = 19.85 },
		{ "red rose", chance = 20.45 },
		{ "bottle of champagne", chance = 2.006 },
		{ "sniper arrow", chance = 11.4, count = 4 },
		{ "great health potion", chance = 0.72 },
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 170 } },
		{ element = "physical", damage = { 0, 120 }, chance = 20, range = 7, missile = "arrow" },
	},

	armor = 40, defense = 40, mitigation = 1.5,
	defenses = {
		{ heals = { 200, 250 }, chance = 20, effect = "blue magic" },
	},
})
