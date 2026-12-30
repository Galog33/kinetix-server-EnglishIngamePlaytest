monster("The Pale Worm", {
	description = "The Pale Worm",
	health = 435000, experience = 30000, speed = 125,
	outfit = { look = 1272, addons = 1 },
	race = "undead",
	corpse = 32702,
	reward_boss = true, pushes_creatures = false,

	boss = { number = 1881, rank = "archfoe" },

	retarget = false,
	flees_below = 1, steady = 95,

	loot = {
		{ "crystal coin", chance = 96.08, count = 2 },
		{ "moonstone", chance = 52.94, count = 2 },
		{ "diamond", chance = 44 },
		{ "ultimate mana potion", chance = 43.14, count = 6 },
		{ "supreme health potion", chance = 29.41, count = 6 },
		{ "berserk potion", chance = 23.53, count = 10 },
		{ "ultimate spirit potion", chance = 23.53, count = 6 },
		{ "cursed bone", chance = 23 },
		{ "bullseye potion", chance = 19.61, count = 10 },
		{ "mastermind potion", chance = 19.61, count = 10 },
		{ 49271, chance = 19.61, count = 10 }, -- transcendence potion
		{ "white gem", chance = 16, count = 2 },
		{ "death toll", chance = 13.73, count = 2 },
		{ "ivory comb", chance = 13.73 },
		{ "silver hand mirror", chance = 13.5 },
		{ "angel figurine", chance = 11.76 },
		{ "soulforged lantern", chance = 7.84 },
		{ "grimace", chance = 5.88 },
		{ "amber", chance = 5.88 },
		{ "amber with a dragonfly", chance = 3.92 },
		{ "ravenous circlet", chance = 3.27 },
		{ "giant amethyst", chance = 3.02 },
		{ "giant topaz", chance = 2.76 },
		{ "amber with a bug", chance = 2.51 },
		{ "ghost claw", chance = 1.96 },
		{ "bloody tears", chance = 1.5 },
		{ "pale worm's scalp", chance = 1.2 },
		{ "ring of souls", chance = 1.01 },
		{ "pair of nightmare boots", chance = 0.754 },
		{ 32621, chance = 0.4 }, -- Ring of souls
		{ "spectral scrap of cloth", chance = 0.25 },
		{ "ghost chestplate", chance = 0.15 },
		{ "spooky hood", chance = 0.15 },
		{ "fabulous legs", chance = 0.15 },
		{ "phantasmal axe", chance = 0.15 },
		{ "ghost backpack", chance = 0.15 },
		{ "soulful legs", chance = 0.15 },
		{ "jade legs", chance = 0.15 },
	},

	resists = { physical = 5, energy = 5, earth = 5, fire = 5, ice = 5, holy = 5, death = 5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 600, 1050 }, over_time = { condition = "poison", total = 4, every = 4 } },
		{ element = "life drain", damage = { 900, 1400 }, effect = "red magic" },
		{ element = "physical", damage = { 1000, 1750 }, every = 1, chance = 40, radius = 2, effect = "poison hit", missile = "small earth" },
		{ drunk = 10, every = 1, chance = 70, range = 7, effect = "energy area", missile = "energy" },
		{ every = 1, chance = 60, range = 7, effect = "energy area", missile = "large rock" }, -- it only shows; the file of Canary says "strength"
		{ element = "energy", damage = { 0, 900 }, chance = 15, length = 5, spread = 3, effect = "energy hit" },
		{ element = "fire", damage = { 600, 1200 }, every = 1, chance = 34, range = 7, radius = 7, effect = "fire area", missile = "fire", aim = "target" },
		{ slows = { by = 0.7, lasts = 20 }, every = 3, chance = 40, effect = "red magic" },
	},

	armor = 150, defense = 150,
	defenses = {
		{ hastens = { by = 0.51, lasts = 20 }, every = 10, chance = 40, effect = "green magic" },
		{ heals = { 1000, 2500 }, every = 5, chance = 60, effect = "blue magic" },
	},
})
