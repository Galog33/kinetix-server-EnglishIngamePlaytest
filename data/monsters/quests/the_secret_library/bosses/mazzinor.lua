monster("Mazzinor", {
	description = "Mazzinor",
	health = 300000, experience = 100000, speed = 115,
	outfit = { look = 1062, head = 85, body = 7, legs = 3, feet = 15, addons = 2 },
	corpse = 22495,
	reward_boss = true,

	boss = { number = 1605, rank = "archfoe" },

	retarget = { every = 2, chance = 4 },
	prefers = { nearest = 100 },
	steady = 98,
	events = { "mazzinorDeath", "mazzinorHealth" },

	loot = {
		{ "platinum coin", chance = 90, count = 38 },
		{ "crystal coin", chance = 70, count = 5 },
		{ "ultimate mana potion", chance = 70, count = 8 },
		{ "ultimate spirit potion", chance = 70, count = 4 },
		{ "supreme health potion", chance = 70, count = 4 },
		{ "berserk potion", chance = 70, count = 2 },
		{ "mastermind potion", chance = 70, count = 2 },
		{ "onyx chip", chance = 70, count = 12 },
		{ "small emerald", chance = 70, count = 12 },
		{ "demon horn", chance = 70 },
		{ "lightning boots", chance = 70 },
		{ 3039, chance = 70 }, -- red gem
		{ "violet gem", chance = 70 },
		{ "stone skin amulet", chance = 70 },
		{ "wand of starstorm", chance = 70 },
		{ "gold token", chance = 30, count = 4 },
		{ "assassin dagger", chance = 30 },
		{ "crystalline armor", chance = 30 },
		{ "dreaded cleaver", chance = 30 },
		{ "frozen lightning", chance = 30 },
		{ "sinister book", chance = 1 },
		{ "wand of dimensions", chance = 0.01 },
	},

	resists = { energy = 5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 90, attack = 80 },
		{ "divine missile", damage = { 135, 700 }, chance = 10 },
		{ "berserk", damage = { 90, 500 }, chance = 20, range = 7 },
		{ element = "life drain", damage = { 135, 280 }, chance = 10, range = 7, radius = 5, effect = "blue magic", aim = "target" },
		{ element = "energy", damage = { 210, 600 }, chance = 10, length = 8, effect = "energy area" },
		{ element = "holy", damage = { 210, 700 }, chance = 10, length = 8, effect = "holy area" },
	},

	armor = 40, defense = 40,
})
