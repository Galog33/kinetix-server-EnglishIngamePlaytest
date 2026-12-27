monster("The Monster", {
	description = "The Monster",
	health = 450000, experience = 30000, speed = 180,
	outfit = { look = 1600 },
	corpse = 42247,
	reward_boss = true,

	boss = { number = 2299, rank = "archfoe" },

	retarget = { every = 4, chance = 15 },
	prefers = { nearest = 60, weakest = 30, most_harmful = 10 },
	critical = 10,

	loot = {
		{ "platinum coin", count = 30 },
		{ 3039, chance = 35.542, count = 2 }, -- red gem
		{ "ultimate health potion", chance = 27, count = 7 },
		{ "ultimate mana potion", chance = 24.3, count = 5 },
		{ "ultimate spirit potion", chance = 25.75, count = 4 },
		{ "mastermind potion", chance = 23.2, count = 3 },
		{ 49271, chance = 23.2, count = 3 }, -- transcendence potion
		{ "berserk potion", chance = 24.8, count = 3 },
		{ "bullseye potion", chance = 23.5, count = 3 },
		{ "yellow gem", chance = 26.2, count = 5 },
		{ "blue gem", chance = 25.1 },
		{ "green gem", chance = 24.6 },
		{ "violet gem", chance = 25.35 },
		{ "giant amethyst", chance = 4.3 },
		{ "giant topaz", chance = 4.6 },
		{ "giant emerald", chance = 4.5 },
		{ 33778, chance = 0.9 }, -- raw watermelon turmaline
		{ "alchemist's notepad", chance = 0.42 },
		{ "antler-horn helmet", chance = 0.39 },
		{ "mutant bone kilt", chance = 0.45 },
		{ "mutated skin armor", chance = 0.43 },
		{ "mutated skin legs", chance = 0.41 },
		{ "stitched mutant hide legs", chance = 0.44 },
		{ "alchemist's boots", chance = 0.46 },
		{ "mutant bone boots", chance = 0.4 },
		{ "mutant hide trousers", chance = 0.4 },
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 2800 } },
		{ element = "energy", damage = { 600, 1200 }, chance = 35, range = 3, radius = 5, effect = "energy area", aim = "target" },
		{ "destroy magic walls", every = 1, chance = 50 },
		{ "boss lesser hex", every = 4, chance = 20, range = 7 },
	},

	armor = 59, defense = 54, mitigation = 3.7,
	defenses = {
		{ heals = { 900, 2400 }, chance = 25, effect = "blue magic" },
	},
})
