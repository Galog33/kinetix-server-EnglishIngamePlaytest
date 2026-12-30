monster("Magma Bubble", {
	description = "magma bubble",
	health = 450000, experience = 80000, speed = 0,
	outfit = { look = 1413 },
	race = "undead",
	corpse = 36847,
	reward_boss = true,

	boss = { number = 2242, rank = "archfoe" },

	retarget = { every = 2, chance = 20 },
	prefers = { nearest = 100 },
	steady = 98,

	loot = {
		{ "crystal coin", count = 60 },
		{ "ultimate mana potion", chance = 32.653, count = 14 },
		{ "ultimate health potion", chance = 30.612, count = 14 },
		{ "bullseye potion", chance = 24.49, count = 5 },
		{ "smoldering eye", chance = 23.2 },
		{ "berserk potion", chance = 22.449, count = 5 },
		{ "mastermind potion", chance = 18.367, count = 5 },
		{ 49271, chance = 18.367, count = 5 }, -- transcendence potion
		{ "ultimate spirit potion", chance = 18.3 },
		{ "giant amethyst", chance = 6.122 },
		{ "giant ruby", chance = 4.082 },
		{ "giant emerald", chance = 4.082 },
		{ "giant sapphire", chance = 2.041 },
		{ "giant topaz", chance = 2.041 },
		{ "fiery tear", chance = 1 },
		{ "arboreal tome", chance = 0.25 },
		{ "arboreal crown", chance = 0.25 },
		{ 39147, chance = 0.25 }, -- spiritthorn armor
		{ 39148, chance = 0.25 }, -- spiritthorn helmet
		{ 50188, chance = 0.25 }, -- ethereal coned hat
		{ "alicorn headguard", chance = 0.25 },
		{ "alicorn quiver", chance = 0.25 },
		{ "arcanomancer regalia", chance = 0.25 },
		{ "arcanomancer folio", chance = 0.25 },
		{ 39183, chance = 0.25 }, -- name = "charged arcanomancer sigil"
		{ 39186, chance = 0.25 }, -- name = "charged arboreal ring"
		{ 39180, chance = 0.25 }, -- name = "charged alicorn ring"
		{ 39177, chance = 0.25 }, -- name = "charged spiritthorn ring"
		{ 50147, chance = 0.25 }, -- name = "charged ethereal ring"
		{ "portable flame", chance = 0.25 },
		{ "firefighting axe", chance = 0.25 },
	},

	resists = { earth = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 275, 750 } },
		{ element = "fire", damage = { 725, 1000 }, chance = 75, range = 8, radius = 3, effect = "burning", missile = "fire", aim = "target" },
		{ element = "fire", damage = { 1700, 2750 }, every = 3.7, chance = 37, length = 8, spread = 3, effect = "red magic" },
		{ element = "fire", damage = { 1000, 2000 }, every = 3.1, chance = 27, range = 8, effect = "fire area", missile = "fire" },
	},

	defense = 65, mitigation = 3.19,
	defenses = {
		{ heals = { 400, 500 }, every = 3, chance = 35, effect = "blue magic" },
		{ hastens = { by = 0.32, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
