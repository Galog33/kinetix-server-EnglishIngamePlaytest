-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Crypt Fiend", {
	health = 30000, experience = 19070, speed = 240,
	outfit = { look = 1885 },
	race = "undead",
	corpse = 52555,

	bestiary = {
		number = 2758, class = "undead", kills = { 200, 2000, 5000 }, points = 100, stars = 5,
		places = "Unhallowed Crypt.",
	},

	says = { "Uhhh!" },

	loot = {
		{ "crystal coin", chance = 32.51 },
		{ "small sapphire", chance = 5.04, count = 15 },
		{ "cyan crystal fragment", chance = 4.87, count = 4 },
		{ "giant tusk", chance = 4.67 },
		{ "blue crystal shard", chance = 2.4, count = 4 },
		{ "crystallized death", chance = 2.28 },
		{ "necromantic core", chance = 2.08 },
		{ 32626, chance = 1.94 }, -- amber
		{ "amber with a bug", chance = 0.99 },
		{ "cluster of crystallized death", chance = 0.92 },
		{ "blue gem", chance = 0.68, count = 4 },
		{ "amber with a dragonfly", chance = 0.34 },
	},

	resists = { physical = -6, energy = 15, earth = -12, fire = -9, ice = 9, holy = -3 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1000 } },
		{ element = "ice", damage = { 1000, 1500 }, chance = 15, radius = 4, effect = "ice area" },
		{ element = "energy", damage = { 900, 1400 }, chance = 16, range = 7, radius = 3, effect = "energy area", missile = "energy", aim = "target" },
		{ element = "death", damage = { 900, 1350 }, chance = 13, length = 6, spread = 3, effect = "death area" },
	},

	armor = 140, defense = 140, mitigation = 4.39,
})
