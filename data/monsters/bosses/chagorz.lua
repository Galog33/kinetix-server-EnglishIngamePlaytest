monster("Chagorz", {
	description = "Chagorz",
	health = 350000, experience = 3250000, speed = 250,
	outfit = { look = 1666 },
	race = "undead",
	corpse = 44024,
	reward_boss = true,

	boss = { number = 2366, rank = "archfoe" },

	retarget = { every = 10, chance = 20 },
	steady = 98,
	events = { "RottenBloodBossDeath" },

	says = { "The light... that... drains!", "RAAAR!", "WILL ... PUNISH ... YOU!", "Darkness ... devours!" },

	loot = {
		{ "crystal coin", chance = 4.516, count = 108 },
		{ "mastermind potion", chance = 4.59, count = 28 },
		{ "supreme health potion", chance = 4.187, count = 154 },
		{ "giant sapphire", chance = 8.753 },
		{ "ultimate mana potion", chance = 4.774, count = 107 },
		{ "violet gem", chance = 10.97, count = 4 },
		{ 3039, chance = 11.176 }, -- red gem
		{ "yellow gem", chance = 11.679 },
		{ "blue gem", chance = 9.259, count = 3 },
		{ "bullseye potion", chance = 5.637, count = 21 },
		{ "giant amethyst", chance = 9.63 },
		{ "giant topaz", chance = 10.192 },
		{ "green gem", chance = 6.929 },
		{ "ultimate spirit potion", chance = 9.075, count = 18 },
		{ "white gem", chance = 7.968, count = 3 },
		{ 43895, chance = 0.299 }, -- Bag you covet
	},

	resists = { physical = 15, energy = 15, earth = 15, fire = 15, ice = 15, holy = 15, death = 15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 1300, 2250 } },
		{ element = "earth", damage = { 500, 900 }, chance = 20, radius = 4, effect = "green rings" },
		{ element = "death", damage = { 500, 900 }, chance = 20, range = 4, radius = 4, effect = "white smoke", aim = "target" },
		{ element = "earth", damage = { 1000, 1200 }, chance = 20, length = 10, effect = "poff" },
		{ element = "life drain", damage = { 1500, 1900 }, chance = 20, length = 10, effect = "grey teleport" },
		{ slows = { by = 0.6, lasts = 20 }, chance = 20, radius = 7, effect = "green magic" },
	},

	armor = 105, defense = 105,
	defenses = {
		{ heals = { 700, 1500 }, every = 3, chance = 10, effect = 236 },
	},
})
