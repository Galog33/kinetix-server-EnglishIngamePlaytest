-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Raubritter Skirmisher", {
	health = 11000, experience = 8550, speed = 160,
	outfit = { look = 1900, head = 94, body = 19, legs = 3, feet = 19 },
	corpse = 52684,

	bestiary = {
		number = 2750, class = "human", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Isle of Ada.",
	},

	says = { "Out... sider, hrngh!", "Must... resist!", "Nnnooo... not... yesss, KILL!" },

	loot = {
		{ 3035, count = { 5, 10 } }, -- platinum coin
		{ "cuirass plate", chance = 4.05 },
		{ "silver poniard", chance = 2.04 },
		{ "gold ring", chance = 1.97 },
		{ "fur armor", chance = 1.17 },
		{ "mercenary sword", chance = 1.02 },
		{ "crown shield", chance = 0.99 },
		{ "gold ingot", chance = 0.95 },
		{ "crown armor", chance = 0.73 },
		{ "marinated sturgeon", chance = 0.22 },
		{ 50150, chance = 0.12 }, -- ring of orange plasma
		{ 23533, chance = 0.11 }, -- ring of red plasma
	},

	resists = { physical = -12, energy = 9, earth = -6, fire = -15, ice = 20, holy = 15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 600 } },
		{ element = "physical", damage = { 450, 800 }, chance = 16, length = 3, spread = 3, effect = "slash" },
		{ element = "physical", damage = { 500, 1000 }, chance = 12, radius = 3, effect = "groundshaker" },
		{ element = "death", damage = { 350, 650 }, chance = 14, range = 5, effect = "death area", missile = "sudden death" },
	},

	armor = 100, defense = 100, mitigation = 3.92,
})
