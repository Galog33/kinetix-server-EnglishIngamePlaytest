monster("Lost Berserker", {
	health = 5900, experience = 4800, speed = 150,
	outfit = { look = 496 },
	corpse = 16071,

	bestiary = {
		number = 888, class = "humanoid", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Warzones 2 and 3.",
	},

	retarget = { every = 4, chance = 15 },
	avoids = { "fire", "energy" },

	says = { "Kill! Kiill! Kill!", "Death! Death! Death!" },

	loot = {
		{ "piggy bank", chance = 3.92 },
		{ "gold coin", chance = 50, count = 100 },
		{ "gold coin", chance = 50, count = 100 },
		{ "platinum coin", count = 9 },
		{ 3097, chance = 2.28 }, -- dwarven ring
		{ "knight axe", chance = 2.07 },
		{ "fire axe", chance = 0.38 },
		{ "royal helmet", chance = 0.15 },
		{ "guardian shield", chance = 1.4 },
		{ "tower shield", chance = 1.002 },
		{ "black shield", chance = 0.64 },
		{ "brown mushroom", chance = 15.19, count = 2 },
		{ "iron ore", chance = 8.49 },
		{ "magic sulphur", chance = 0.72 },
		{ "chaos mace", chance = 0.55 },
		{ "spiked squelcher", chance = 0.81 },
		{ "great mana potion", chance = 13.65 },
		{ "great health potion", chance = 13.65 },
		{ "terra boots", chance = 0.64 },
		{ "small topaz", chance = 7.97, count = 2 },
		{ "clay lump", chance = 0.93 },
		{ 12600, chance = 2.05 }, -- coal
		{ "violet crystal shard", chance = 3.5 },
		{ "brown crystal splinter", chance = 7.54, count = 2 },
		{ "blue crystal splinter", chance = 4.61 },
		{ "green crystal fragment", chance = 6.87 },
		{ "drill bolt", chance = 8.21, count = 10 },
	},

	resists = { physical = 20, earth = 100, fire = 10, ice = 10, death = 15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 501 } },
		{ element = "physical", damage = { 0, 300 }, chance = 15, range = 7, missile = "whirling axe" },
		{ element = "physical", damage = { 0, 250 }, chance = 15, range = 7, radius = 3, effect = "explosion", missile = "explosion", aim = "target" },
		{ element = "mana drain", damage = { 50, 100 }, chance = 10, radius = 5, effect = "red magic" },
		{ slows = { by = 0.8, lasts = 20 }, chance = 10, radius = 2, effect = "red magic" },
	},

	armor = 80, defense = 40, mitigation = 3.82,
})
