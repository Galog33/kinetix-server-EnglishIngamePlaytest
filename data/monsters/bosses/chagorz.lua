-- ASSUMED(15.40): what it does and about how much it hurts is told by the guides,
-- how often is not. What it leaves on the ground is in `scripts/fights/rotten_blood.lua`.
monster("Chagorz", {
	description = "Chagorz",
	health = 600000, experience = 3250000, speed = 250,
	outfit = { look = 1666, addons = 3 },
	race = "undead",
	corpse = 44024,
	reward_boss = true,

	boss = { number = 2366, rank = "archfoe" },

	retarget = { every = 10, chance = 20 },
	steady = 98,

	says = { "The ... light ... that ... drains!", "Light ... that ... isn't!", "Darkness ... devours!" },

	loot = {
		{ 49271, chance = 29.5, count = { 11, 39 } }, -- transcendence potion
		{ "berserk potion", chance = 16.4, count = 40 },
		{ "gold ingot", chance = 14.5 },
		{ "yellow gem", chance = 11.679 },
		{ 3039, chance = 11.176 }, -- red gem
		{ "violet gem", chance = 10.97, count = 4 },
		{ "giant topaz", chance = 10.192 },
		{ "giant amethyst", chance = 9.63 },
		{ "blue gem", chance = 9.259, count = 3 },
		{ "ultimate spirit potion", chance = 9.075, count = 18 },
		{ "giant sapphire", chance = 8.753 },
		{ "white gem", chance = 7.968, count = 3 },
		{ "dragon figurine", chance = 7.23 },
		{ "green gem", chance = 6.929 },
		{ "bullseye potion", chance = 5.637, count = 21 },
		{ 43966, chance = 4.82 }, -- chagorz igneous obsidian
		{ "ultimate mana potion", chance = 4.774, count = 107 },
		{ "mastermind potion", chance = 4.59, count = 28 },
		{ "crystal coin", chance = 4.516, count = 108 },
		{ "supreme health potion", chance = 4.187, count = 154 },
		{ 43504, chance = 2.41 }, -- essence of chagorz
		{ 43961, chance = 2.41 }, -- darklight figurine
		{ 43900, chance = 1.64 }, -- darklight geode
		{ "spiritualist gem", chance = 1.64 },
		{ "unicorn figurine", chance = 1.64 },
		{ "raw watermelon tourmaline", chance = 1.64 },
		{ 44048, chance = 1 }, -- spiritual horseshoe. ASSUMED(15.40): the chance
		{ 43895, chance = 0.299 }, -- Bag you covet
	},

	resists = { energy = 35, fire = -5, ice = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 1300, 2250 } },
		{ "largepinkring", damage = { 3200, 4000 }, chance = 10 },
		{ element = "death", damage = { 400, 600 }, chance = 20, radius = 4, effect = "death area" },
		{ element = "death", damage = { 400, 600 }, chance = 20, range = 7, radius = 3, effect = "death area", aim = "target" },
		{ element = "death", damage = { 1000, 1500 }, chance = 15, length = 8, effect = "death area" },
		{ element = "mana drain", damage = { 400, 600 }, chance = 20, radius = 4, effect = "blue magic" },
		{ slows = { by = 0.6, lasts = 15 }, chance = 20, radius = 7, effect = "green magic" },
	},

	armor = 105, defense = 105,
	defenses = {
		{ heals = { 700, 1500 }, every = 3, chance = 10, effect = 236 },
	},
})
