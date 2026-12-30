monster("General Murius", {
	description = "General Murius",
	health = 550, experience = 450, speed = 125,
	outfit = { look = 611 },
	corpse = 21091,
	reward_boss = true,

	boss = { number = 207, rank = "nemesis" },

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 70, weakest = 10, most_harmful = 20 },

	says = { "You will get what you deserve!", "Feel the power of the Mooh'Tah!", "For the king!", "Guards!" },

	loot = {
		{ "minotaur horn", count = 2 },
		{ "minotaur leather" },
		{ "gold coin", chance = 92.31, count = 97 },
		{ "platinum coin", chance = 92.31, count = 3 },
		{ "brass armor", chance = 76.92 },
		{ "double axe", chance = 76.92 },
		{ "piercing bolt", chance = 38.46, count = 11 },
		{ "meat", chance = 30.77 },
		{ "battle shield", chance = 23.08 },
		{ "chain legs", chance = 23.08 },
		{ 7401, chance = 23.08 }, -- minotaur trophy
		{ "power bolt", chance = 23.08, count = 7 },
		{ "chain armor", chance = 8.7 }, -- ASSUMED(15.40): the chance
		{ "fishing rod", chance = 7.69 },
		{ "strong health potion", chance = 7.69 },
		{ "scale armor", chance = 5.5 }, -- ASSUMED(15.40): the chance
		{ "steel shield", chance = 1.9 }, -- ASSUMED(15.40): the chance
		{ "wand of cosmic energy", chance = 1 }, -- ASSUMED(15.40): the chance
	},

	resists = { fire = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 170 } },
		{ element = "physical", damage = { 0, 120 }, every = 1, chance = 12, range = 7, missile = "bolt" },
		{ element = "physical", damage = { 0, 80 }, every = 1, chance = 10, radius = 3, effect = "hit area" },
	},

	armor = 16, defense = 22,
	defenses = {
		{ heals = { 50, 100 }, every = 1, chance = 15, effect = "blue magic" },
		{ hastens = { by = 0.275, lasts = 5 }, chance = 15, effect = "red magic" },
	},

	summons = {
		most = 4,
		{ "Minotaur Archer", every = 1, chance = 15, most = 2 },
		{ "Minotaur Guard", every = 1, chance = 12, most = 2 },
	},
})
