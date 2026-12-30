-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Cyclursus", {
	health = 13500, experience = 11775, speed = 200,
	outfit = { look = 1884 },
	race = "undead",
	corpse = 52551,

	bestiary = {
		number = 2757, class = "undead", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Forsaken Crypt.",
	},

	says = { "Crrrrk!" },

	loot = {
		{ 3035, chance = 23.96, count = { 10, 20 } }, -- platinum coin
		{ "crystal coin", chance = 9.8 },
		{ "cyan crystal fragment", chance = 5.94, count = 4 },
		{ "crystallized death", chance = 4.06 },
		{ "small sapphire", chance = 3.47, count = 15 },
		{ "blue crystal shard", chance = 2.38, count = 4 },
		{ "deadly fangs", chance = 1.09 },
		{ "crystal crossbow", chance = 0.89 },
		{ "blue gem", chance = 0.79, count = 4 },
		{ "necromantic core", chance = 0.69 },
		{ "skull helmet", chance = 0.4 },
		{ "honeycomb", chance = 0.1 },
	},

	resists = { energy = -3, earth = -3, fire = -3, ice = -3, holy = -3, death = -12 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 650 } },
		{ element = "ice", damage = { 500, 900 }, chance = 16, range = 7, radius = 3, effect = "ice area", missile = "ice", aim = "target" },
		{ element = "death", damage = { 550, 1000 }, chance = 14, length = 5, spread = 3, effect = "death area" },
		{ slows = { by = 0.4, lasts = 5 }, chance = 10, radius = 4, effect = "stun" },
	},

	armor = 95, defense = 95, mitigation = 5.12,
})
