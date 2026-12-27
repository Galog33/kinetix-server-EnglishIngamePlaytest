monster("Tentugly's Head", {
	description = "Tentugly's Head",
	health = 75000, experience = 40000, speed = 0,
	outfit = { item = 35105 },
	corpse = 35600,
	reward_boss = true, pushes_items = false,

	boss = { number = 2238, rank = "archfoe" },

	prefers = { nearest = 100 },
	steady = 70,
	avoids = { "fire", "energy", "poison" },
	events = { "TentuglysHeadDeath" },

	loot = {
		{ 3043, chance = 59.86, count = 3 }, -- crystal coin
		{ 23373, chance = 59.86, count = 34 }, -- ultimate mana potion
		{ 7643, chance = 47.89, count = 33 }, -- ultimate health potion
		{ 23374, chance = 28.87, count = { 2, 19 } }, -- ultimate spirit potion
		{ 7439, chance = 23.94, count = 9 }, -- berserk potion
		{ 3035, chance = 23.24, count = { 2, 19 } }, -- platinum coin
		{ 7443, chance = 20.42, count = 9 }, -- bullseye potion
		{ 7440, chance = 16.9, count = { 2, 9 } }, -- mastermind potion
		{ 51302, chance = 16.9, count = { 2, 9 } }, -- transcendence potion
		{ 35572, chance = 13.38, count = { 3, 86 } }, -- pirate coin
		{ 35508, chance = 7.75 }, -- cheesy key
		{ 32623, chance = 4.93 }, -- giant topaz
		{ 35571, chance = 4.23 }, -- small treasure chest
		{ 35581, chance = 3.52 }, -- golden cheese wedge
		{ 35580, chance = 3.52 }, -- golden skull
		{ 32622, chance = 2.82 }, -- giant amethyst
		{ 31911, chance = 2.82 }, -- sea horse figurine
		{ 30059, chance = 2.11 }, -- giant ruby
		{ 35579, chance = 2.11 }, -- golden dustbin
		{ 35576, chance = 2.11 }, -- plushie of tentugly
		{ 35611, chance = 2.11 }, -- tentacle of tentugly
		{ 35578, chance = 1.41 }, -- tiara
		{ 35610, chance = 0.7 }, -- tentugly's eye
		{ 35612, chance = 0.7 }, -- tentugly's jaws
	},

	resists = { energy = 30, earth = -30, fire = -20 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 400 } },
		{ element = "energy", damage = { 100, 400 }, chance = 40, range = 5, radius = 4, effect = "ghostly bite", missile = "energy", aim = "target" },
		{ "energy wavet", damage = { 0, 250 }, chance = 30 },
		{ element = "energy", damage = { 100, 300 }, chance = 50, radius = 5, effect = "energy loss" },
	},

	armor = 82, defense = 60,
})
