-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Raubritter Marksman", {
	health = 10500, experience = 9025, speed = 170,
	outfit = { look = 1901, head = 94, body = 19, legs = 118, feet = 2, addons = 2 },
	corpse = 52688,

	bestiary = {
		number = 2751, class = "human", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Isle of Ada.",
	},

	distance = 4,

	says = { "This is ours now!", "I'll... hunt you... down!", "Gnnnah!!!" },

	loot = {
		{ 3035, count = { 6, 12 } }, -- platinum coin
		{ "cuirass plate", chance = 4.96 },
		{ "stag parchment", chance = 2.45, count = 2 },
		{ "blue crystal shard", chance = 1.93 },
		{ "violet crystal shard", chance = 1.92 },
		{ "green crystal shard", chance = 1.92 },
		{ "green gem", chance = 0.81 },
		{ "blue gem", chance = 0.77 },
		{ "terra mantle", chance = 0.71 },
		{ "crystalline arrow", chance = 0.52, count = { 10, 20 } },
		{ 23529, chance = 0.49 }, -- ring of blue plasma
		{ "composite hornbow", chance = 0.46 },
		{ "violet gem", chance = 0.27 },
	},

	resists = { physical = -16, energy = 12, earth = -12, fire = -12, ice = 15, holy = 15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 300 } },
		{ element = "physical", damage = { 450, 850 }, chance = 22, range = 7, effect = "explosion hit", missile = "piercing bolt" },
		{ element = "physical", damage = { 500, 1000 }, chance = 12, range = 7, radius = 3, effect = "explosion", missile = "burst arrow", aim = "target" },
		{ element = "energy", damage = { 350, 650 }, chance = 14, length = 7, effect = "energy area" },
	},

	armor = 90, defense = 90, mitigation = 3.45,
})
