-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Iceplume Strider", {
	health = 8500, experience = 8150, speed = 170,
	outfit = { look = 1950, body = 51 },
	race = "undead",
	corpse = 54333,

	bestiary = {
		number = 2803, class = "construct", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Asura Citadel.",
	},

	says = { "*clink*", "*crack*", "Krrrk ... krrk ..." },

	loot = {
		{ 3035, chance = 89.44, count = 15 }, -- platinum coin
		{ "small sapphire", chance = 15.27, count = 3 },
		{ "crystal coin", chance = 7.75 },
		{ "ice shard", chance = 4.79, count = 19 },
		{ "blue gem", chance = 2.81 },
		{ "northwind rod", chance = 2.43 },
		{ "blue robe", chance = 0.99 },
		{ 3007, chance = 0.76 }, -- crystal ring
	},

	resists = { physical = -5, energy = 10, earth = -5, fire = -5, ice = 10, holy = 10, death = -5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 450 } },
		{ element = "ice", damage = { 320, 580 }, chance = 18, length = 5, spread = 3, effect = "giant ice" },
		{ element = "ice", damage = { 300, 520 }, chance = 16, range = 7, radius = 3, effect = "ice area", missile = "ice", aim = "target" },
		{ element = "energy", damage = { 280, 480 }, chance = 12, length = 6, effect = "energy area" },
	},

	armor = 85, defense = 85, mitigation = 3.68,
})
