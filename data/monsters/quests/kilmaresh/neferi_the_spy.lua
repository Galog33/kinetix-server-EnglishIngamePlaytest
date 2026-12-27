monster("Neferi the Spy", {
	description = "Neferi the Spy",
	health = 28000, experience = 19650, speed = 115,
	outfit = { look = 149, head = 95, body = 121, legs = 94, feet = 1 },
	corpse = 36982,

	boss = { number = 2105, rank = "archfoe" },

	prefers = { nearest = 100 },
	steady = 70,

	loot = {
		{ "crystal coin", chance = 4.366 },
		{ "terra rod", chance = 2.276 },
		{ "dagger", chance = 1.791 },
		{ "ultimate health potion", chance = 1.119, count = 4 },
		{ "gold ingot", chance = 1.045 },
		{ "great spirit potion", chance = 0.784, count = 2 },
		{ "fire sword", chance = 0.746 },
		{ "terra boots", chance = 0.522 },
		{ "hailstorm rod", chance = 0.485 },
		{ "lightning headband", chance = 0.41 },
		{ "terra hood", chance = 0.373 },
		{ "knight axe", chance = 0.336 },
		{ "lightning legs", chance = 0.336 },
		{ 23533, chance = 0.299 }, -- ring of red plasma
		{ "spellbook of warding", chance = 0.261 },
		{ "glacier shoes", chance = 0.224 },
		{ "knight armor", chance = 0.224 },
		{ "eye-embroidered veil", chance = 0.187 },
		{ "violet crystal shard", chance = 0.187 },
		{ "glacier mask", chance = 0.149 },
		{ "sea horse figurine", chance = 0.149 },
		{ 3049, chance = 0.149 }, -- stealth ring
		{ "violet gem", chance = 0.149 },
		{ "golden mask", chance = 0.075 },
	},

	resists = { ice = -10, death = 20 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 150, 350 } },
		{ element = "earth", damage = { 700, 1100 }, chance = 60, radius = 3, effect = "small plants" },
		{ element = "death", damage = { 650, 800 }, chance = 20, range = 5, radius = 3, effect = "death area", missile = "sudden death", aim = "target" },
	},

	armor = 82, defense = 60,
})
