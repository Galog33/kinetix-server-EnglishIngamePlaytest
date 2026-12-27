monster("Ugly Monster", {
	health = 10000, experience = 1000, speed = 340,
	outfit = { look = 1218 },
	corpse = 31551,

	prefers = { nearest = 100 },
	distance = 4,
	events = { "UglyMonsterDeath", "UglyMonsterDrop" },

	loot = {
		{ "cobra crossbow", chance = 0.3 },
		{ "cobra hood", chance = 0.3 },
		{ "cobra axe", chance = 0.3 },
		{ "cobra boots", chance = 0.3 },
		{ "cobra sword", chance = 0.3 },
		{ "cobra wand", chance = 0.3 },
		{ "cobra rod", chance = 0.3 },
		{ "cobra club", chance = 0.3 },
	},

	resists = { energy = 20, earth = 100, fire = 20, ice = 20, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 120 } },
		{ becomes = { monster = "Ugly Monster", lasts = 10 }, chance = 10, range = 5, missile = "earth" },
		{ drunk = 5, chance = 10, range = 5, missile = "earth" },
	},

	defense = 48,
	defenses = {
		{ invisible = 10, chance = 8, effect = "hit area" },
	},
})
