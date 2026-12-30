monster("Memory of a Mammoth", {
	health = 3850, experience = 1830, speed = 95,
	outfit = { look = 199 },
	corpse = 6074,
	pushes_creatures = false,

	prefers = { nearest = 100 },

	loot = {
		{ "gold coin", chance = 90, count = 40 },
		{ "meat", chance = 52.9 },
		{ "ham", chance = 30, count = 3 },
		{ "small topaz", chance = 12.4 },
		{ "furry club", chance = 9.12 },
		{ "mammoth tusk", chance = 7.5, count = 2 },
		{ "tusk shield", chance = 7.3 },
		{ "thick fur", chance = 7.28 },
		{ "bottle of champagne", chance = 7.28 },
		{ 37531, chance = 5.155 }, -- candy floss
		{ "mammoth whopper", chance = 2.8 },
		{ "special fx box", chance = 0.73 },
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 110 } },
	},

	armor = 25, defense = 25, mitigation = 2.55,
})
