-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Silverfrost Sentinel", {
	health = 9500, experience = 8450, speed = 140,
	outfit = { look = 1951, head = 81, body = 113 },
	race = "undead",
	corpse = 54337,

	bestiary = {
		number = 2804, class = "construct", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Asura Citadel.",
	},

	says = { "Chrrrk ...", "Krrrshhh!", "*crack*" },

	loot = {
		{ 3035, chance = 86.79, count = 20 }, -- platinum coin
		{ "small sapphire", chance = 22.29, count = 3 },
		{ "crystal coin", chance = 7.94 },
		{ "ice shard", chance = 4.35, count = 9 },
		{ "diamond sceptre", chance = 3.51 },
		{ "ice rapier", chance = 2.6 },
		{ "blue gem", chance = 2.14 },
		{ 3007, chance = 1.3 }, -- crystal ring
		{ "glacier mask", chance = 1.07 },
	},

	resists = { physical = -10, energy = 10, earth = -10, fire = -5, ice = 15, holy = 10, death = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 500 } },
		{ element = "ice", damage = { 340, 600 }, chance = 16, radius = 4, effect = "ice tornado" },
		{ element = "ice", damage = { 320, 560 }, chance = 16, length = 7, effect = "giant ice" },
		{ element = "physical", damage = { 300, 560 }, chance = 12, range = 7, radius = 2, effect = "stones", missile = "large rock", aim = "target" },
	},

	armor = 110, defense = 110, mitigation = 2.99,
})
