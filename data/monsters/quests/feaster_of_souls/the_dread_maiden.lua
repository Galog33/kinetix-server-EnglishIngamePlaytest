monster("The Dread Maiden", {
	description = "The Dread Maiden",
	health = 300000, experience = 72000, speed = 125,
	outfit = { look = 1278 },
	race = "undead",
	corpse = 32744,
	reward_boss = true, pushes_creatures = false,

	boss = { number = 1872, rank = "archfoe" },

	retarget = false,
	steady = 95,

	says = { "You will be mine for eternity!" },

	loot = {
		{ 3043, count = 2 }, -- crystal coin
		{ 32770, chance = 48 }, -- diamond
		{ 32769, chance = 48 }, -- white gem
		{ 23373, chance = 44, count = { 3, 11 } }, -- ultimate mana potion
		{ 32771, chance = 40, count = 2 }, -- moonstone
		{ 23374, chance = 36, count = { 2, 9 } }, -- ultimate spirit potion
		{ 32772, chance = 20 }, -- silver hand mirror
		{ 23375, chance = 20, count = { 4, 9 } }, -- supreme health potion
		{ 7443, chance = 16, count = { 2, 16 } }, -- bullseye potion
		{ 32773, chance = 16 }, -- ivory comb
		{ 32626, chance = 12 }, -- amber
		{ 7439, chance = 12, count = { 6, 15 } }, -- berserk potion
		{ 7440, chance = 12, count = { 4, 15 } }, -- mastermind potion
		{ 49271, chance = 12, count = { 4, 15 } }, -- transcendence potion
		{ 32703, chance = 8, count = 3 }, -- death toll
		{ 32589, chance = 4 }, -- angel figurine
		{ 32774, chance = 4 }, -- cursed bone
		{ 32596, chance = 4 }, -- dark bell (Silver)
		{ 32622, chance = 4 }, -- giant amethyst
		{ 32595, chance = 4 }, -- jagged sickle
		{ 32591, chance = 4 }, -- soulforged lantern
		{ "giant topaz", chance = 2.94 },
		{ "amber with a dragonfly", chance = 2.94 },
		{ "amber with a bug", chance = 2.55 },
		{ 32619, chance = 0.73 }, -- pair of nightmare boots
		{ 32631, chance = 0.73 }, -- ghost claw
		{ 32630, chance = 0.73 }, -- spooky hood
	},

	resists = { fire = -10, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 100, 600 }, over_time = { condition = "poison", total = 4, every = 4 } },
		{ element = "death", damage = { 350, 750 }, chance = 35, radius = 4, effect = "small clouds", missile = "death", aim = "target" },
		{ element = "death", damage = { 600, 1500 }, every = 4, chance = 50, length = 7, effect = "poff" },
		{ "dread rcircle", damage = { 400, 1000 }, chance = 40 },
	},

	armor = 170, defense = 170,
	defenses = {
		{ hastens = { by = 0.51, lasts = 20 }, every = 10, chance = 40, effect = "green magic" },
		{ heals = { 1000, 2500 }, every = 5, chance = 60, effect = "blue magic" },
	},
})
