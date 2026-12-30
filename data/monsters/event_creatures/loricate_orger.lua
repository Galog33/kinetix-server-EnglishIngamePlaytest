-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Loricate Orger", {
	health = 750, experience = 570, speed = 115,
	outfit = { look = 1255, head = 79, body = 6, legs = 94, feet = 2, addons = 1 },
	corpse = 32109,
	prey = false,

	bestiary = {
		number = 1857, class = "giant", kills = { 50, 500, 1000 }, points = 25, stars = 3, occurrence = "rare",
		places = "Orcsoberfest Island.",
	},

	flees_below = 15, avoids = { "fire", "energy", "poison" },

	loot = {
		{ 3035, count = 3 }, -- platinum coin
		{ "brass helmet", chance = 10.24 },
		{ "plate armor", chance = 9 },
		{ "copper shield", chance = 7.59 },
		{ "soldier helmet", chance = 6.74 },
		{ 6299, chance = 4.33 }, -- death ring
		{ "brass armor", chance = 4.21 },
		{ "studded shield", chance = 4.14 },
		{ "bone shield", chance = 3.31 },
		{ "crowbar", chance = 2.9 },
		{ "studded armor", chance = 2.9 },
		{ "viking helmet", chance = 2.81 },
	},

	resists = { energy = 20, earth = -10, holy = 10, death = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 240 } },
		{ element = "earth", damage = { 50, 140 }, chance = 15, range = 5, effect = "poison hit", missile = "poison" },
		{ element = "fire", damage = { 45, 120 }, chance = 12, radius = 3, effect = "fire area" },
	},

	armor = 37, defense = 37, mitigation = 1.35,
})
