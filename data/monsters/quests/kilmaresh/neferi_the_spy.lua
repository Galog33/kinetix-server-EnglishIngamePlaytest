monster("Neferi the Spy", {
	description = "Neferi the Spy",
	health = 28000, experience = 19650, speed = 115,
	outfit = { look = 149, head = 95, body = 120, legs = 94, feet = 3 },
	corpse = 36982,

	boss = { number = 2105, rank = "archfoe" },

	prefers = { nearest = 100 },
	steady = 70,

	loot = {
		{ "crystal coin", chance = 46.9 },
		{ "dagger", chance = 22 },
		{ "terra rod", chance = 21.8 },
		{ "ultimate health potion", chance = 10.8, count = 4 },
		{ "gold ingot", chance = 10.8 },
		{ "great spirit potion", chance = 7.14, count = 2 },
		{ "fire sword", chance = 6.79 },
		{ "terra boots", chance = 4.7 },
		{ "hailstorm rod", chance = 4.36 },
		{ "lightning headband", chance = 4.36 },
		{ 23533, chance = 4.36 }, -- ring of red plasma
		{ "terra hood", chance = 0.373 },
		{ "knight axe", chance = 0.336 },
		{ "lightning legs", chance = 0.336 },
		{ "spellbook of warding", chance = 0.261 },
		{ "glacier shoes", chance = 0.224 },
		{ "knight armor", chance = 0.224 },
		{ "eye-embroidered veil", chance = 0.187 },
		{ "violet crystal shard", chance = 0.187 },
		{ "tagralt-inlaid scabbard", chance = 0.174 },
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
