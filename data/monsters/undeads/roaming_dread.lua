-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Roaming Dread", {
	health = 14500, experience = 10350, speed = 190,
	outfit = { look = 1904 },
	race = "undead",
	corpse = 52559,

	bestiary = {
		number = 2765, class = "undead", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Forsaken Crypt.",
	},

	loot = {
		{ 3035, chance = 23.97, count = { 10, 20 } }, -- platinum coin
		{ "crystal coin", chance = 11.34 },
		{ "green crystal fragment", chance = 4.96, count = 4 },
		{ "crystallized death", chance = 4.28 },
		{ "small emerald", chance = 3.01, count = 15 },
		{ "toe nails", chance = 2.48 },
		{ "green crystal shard", chance = 1.73, count = 4 },
		{ "jade hammer", chance = 1.5 },
		{ "necromantic core", chance = 0.9 },
		{ "crystal mace", chance = 0.83 },
		{ "crystalline armor", chance = 0.83 },
		{ "green gem", chance = 0.15, count = { 2, 4 } },
	},

	resists = { energy = -9, earth = -9, fire = -9, ice = -9, death = -18 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 650 } },
		{ element = "ice", damage = { 500, 900 }, chance = 16, range = 7, radius = 3, effect = "ice area", missile = "ice", aim = "target" },
		{ element = "death", damage = { 500, 950 }, chance = 14, radius = 3, effect = "death area" },
		{ element = "energy", damage = { 500, 900 }, chance = 12, length = 7, effect = "energy area" },
	},

	armor = 120, defense = 120, mitigation = 4.39,
})
