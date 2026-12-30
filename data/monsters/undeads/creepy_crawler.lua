-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Creepy Crawler", {
	health = 27000, experience = 22380, speed = 260,
	outfit = { look = 1890 },
	race = "undead",
	corpse = 52575,

	bestiary = {
		number = 2763, class = "undead", kills = { 200, 2000, 5000 }, points = 100, stars = 5,
		places = "Unhallowed Crypt.",
	},

	loot = {
		{ "crystal coin", chance = 38.81 },
		{ "crystallized death", chance = 4.93 },
		{ "cyan crystal fragment", chance = 4.64, count = 4 },
		{ "giant tusk", chance = 4.6 },
		{ "blue crystal shard", chance = 2.67, count = 4 },
		{ 32626, chance = 2.55 }, -- amber
		{ "necromantic core", chance = 2.38 },
		{ "cluster of crystallized death", chance = 1.19 },
		{ "blue gem", chance = 0.94, count = 4 },
		{ "amber with a bug", chance = 0.82 },
		{ "amber with a dragonfly", chance = 0.66 },
	},

	resists = { physical = 6, energy = 12, earth = -12, fire = -12, ice = 6, holy = -6, death = 3 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1000 } },
		{ element = "energy", damage = { 900, 1400 }, chance = 15, range = 7, radius = 3, effect = "energy area", missile = "energy", aim = "target" },
		{ element = "physical", damage = { 850, 1300 }, chance = 14, length = 5, spread = 3, effect = "stones" },
		{ frightens = 2, chance = 8, range = 5, effect = "ghost smoke" },
	},

	armor = 100, defense = 100, mitigation = 6.6,
})
