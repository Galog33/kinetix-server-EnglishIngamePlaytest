monster("Plunder Patriarch", {
	description = "plunder patriarch",
	health = 20000, experience = 0, speed = 40,
	outfit = { look = 1567 },
	race = "undead",
	corpse = 39538,
	reward_boss = true,

	retarget = { every = 2, chance = 20 },
	flees_below = 5000, steady = 98,
	avoids = { "fire", "energy", "poison" },

	loot = {
		{ "primal bag", unique = true },
		{ "crystal coin", count = 60 },
		{ "ultimate mana potion", chance = 32.653, count = 14 },
		{ "ultimate health potion", chance = 30.612, count = 14 },
		{ "bullseye potion", chance = 24.49, count = 5 },
		{ "berserk potion", chance = 22.449, count = 5 },
		{ "mastermind potion", chance = 18.367, count = 5 },
		{ "royal almandine", chance = 8.322 },
		{ "raw watermelon tourmaline", chance = 7.322 },
		{ "giant amethyst", chance = 6.122 },
		{ "giant ruby", chance = 4.082 },
		{ "giant emerald", chance = 4.082 },
		{ "giant sapphire", chance = 2.041 },
		{ "giant topaz", chance = 2.041 },
		{ "amber with a bug", chance = 2.45 },
		{ "amber with a dragonfly", chance = 2.15 },
		{ "arboreal tome", chance = 0.1 },
		{ "arboreal crown", chance = 0.1 },
		{ 39147, chance = 0.1 }, -- spiritthorn armor
		{ 39148, chance = 0.1 }, -- spiritthorn helmet
		{ "alicorn headguard", chance = 0.1 },
		{ "alicorn quiver", chance = 0.1 },
		{ "arcanomancer regalia", chance = 0.1 },
		{ "arcanomancer folio", chance = 0.1 },
		{ 39183, chance = 0.1 }, -- name = "charged arcanomancer sigil"
		{ 39186, chance = 0.1 }, -- name = "charged arboreal ring"
		{ 39180, chance = 0.1 }, -- name = "charged alicorn ring"
		{ 39177, chance = 0.1 }, -- name = "charged spiritthorn ring"
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 950 }, every = 0.2, chance = 20 },
		{ element = "fire", damage = { 600, 1000 }, chance = 30 },
		{ element = "fire", damage = { 500, 700 }, chance = 25, length = 5, spread = 2, effect = "fire area" },
	},

	defense = 65,
	defenses = {
		{ heals = { 400, 500 }, every = 3, chance = 35, effect = "blue magic" },
		{ hastens = { by = 0.32, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
