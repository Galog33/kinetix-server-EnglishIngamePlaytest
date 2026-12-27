monster("Black Knight", {
	description = "Black Knight",
	health = 1800, experience = 1600, speed = 125,
	outfit = { look = 131, head = 95, body = 95, legs = 95, feet = 95, addons = 3 },
	corpse = 18074,
	reward_boss = true,

	boss = { number = 46, rank = "bane" },

	prefers = { nearest = 80, weakest = 10, most_harmful = 10 },
	events = { "BlackKnightDeath" },

	says = { "By Bolg's blood!", "You're no match for me!" },
	shouts = { "NO PRISONERS!", "NO MERCY!", "MINE!" },

	loot = {
		{ "gold coin", chance = 23, count = 80 },
		{ "gold coin", chance = 23, count = 56 },
		{ "spear", chance = 30.8, count = 3 },
		{ "brown bread", chance = 21.6, count = 2 },
		{ 3003, chance = 16.02 }, -- rope
		{ "brass legs", chance = 12.2 },
		{ "halberd", chance = 11.85 },
		{ "plate armor", chance = 10.37 },
		{ "steel helmet", chance = 11.22 },
		{ "two handed sword", chance = 8.47 },
		{ "battle hammer", chance = 6.91 },
		{ "warrior helmet", chance = 4.71 },
		{ "knight axe", chance = 2.63 },
		{ "dark helmet", chance = 2.43 },
		{ "dark armor", chance = 2.02 },
		{ "knight legs", chance = 1.05 },
		{ "knight armor", chance = 0.75 },
		{ "ruby necklace", chance = 0.75 },
		{ "lightning legs", chance = 0.58 },
		{ "boots of haste", chance = 0.4 },
		{ "dragon lance", chance = 0.29 },
		{ "piggy bank", chance = 0.12 },
	},

	resists = { physical = 10, energy = 80, earth = 100, fire = 95, ice = 100, holy = -8, death = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 300 } },
		{ element = "physical", damage = { 0, 200 }, chance = 20, range = 7, missile = "spear" },
	},

	armor = 42, defense = 40,
})
