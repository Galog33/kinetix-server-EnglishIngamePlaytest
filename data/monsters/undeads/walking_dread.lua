-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Walking Dread", {
	health = 25000, experience = 18000, speed = 225,
	outfit = { look = 1886 },
	race = "undead",
	corpse = 52559,

	bestiary = {
		number = 2759, class = "undead", kills = { 200, 2000, 5000 }, points = 100, stars = 5,
		places = "Forgotten Crypt.",
	},

	says = { "Haaarrgh!", "Uuuhmmm!" },

	loot = {
		{ "crystal coin", chance = 39.4 },
		{ "cyan crystal fragment", chance = 6.07, count = 4 },
		{ "small sapphire", chance = 5.04, count = 15 },
		{ "blue crystal shard", chance = 4.24, count = 4 },
		{ "toe nails", chance = 2.91 },
		{ "crystallized death", chance = 1.91 },
		{ "blue gem", chance = 1, count = 4 },
		{ "necromantic core", chance = 0.8 },
		{ "relic sword", chance = 0.38 },
		{ "abyss hammer", chance = 0.25 },
		{ "onyx flail", chance = 0.19 },
	},

	resists = { physical = -9, energy = -9, earth = 9, fire = 12, ice = -12, death = -3 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 300, 900 } },
		{ element = "energy", damage = { 1000, 1500 }, chance = 16, range = 7, effect = "energy area", missile = "energy" },
		{ element = "death", damage = { 500, 1000 }, chance = 16, range = 7, radius = 3, effect = "death area", missile = "sudden death", aim = "target" },
		{ element = "physical", damage = { 800, 1200 }, chance = 12, radius = 3, effect = "groundshaker" },
	},

	armor = 120, defense = 120, mitigation = 4.39,
})
