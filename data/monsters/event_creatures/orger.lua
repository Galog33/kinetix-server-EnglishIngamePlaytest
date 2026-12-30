-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Orger", {
	health = 700, experience = 550, speed = 120,
	outfit = { look = 1255, head = 79, body = 6, legs = 94, feet = 2 },
	corpse = 32109,
	prey = false,

	bestiary = {
		number = 1841, class = "giant", kills = { 50, 500, 1000 }, points = 25, stars = 3, occurrence = "rare",
		places = "Orcsoberfest Island.",
	},

	flees_below = 15, avoids = { "fire", "energy", "poison" },

	loot = {
		{ 3035, count = 3 }, -- platinum coin
		{ "bone club", chance = 19.6 },
		{ "battle hammer", chance = 16.78 },
		{ "copper shield", chance = 7.78 },
		{ "studded shield", chance = 4.21 },
		{ "combat knife", chance = 3.65 },
		{ "double axe", chance = 3.55 },
		{ 3289, chance = 3.48 }, -- staff
		{ "bone shield", chance = 3.26 },
		{ "crowbar", chance = 3.03 },
		{ "battle axe", chance = 2.84 },
		{ "spiky club", chance = 2.38 },
	},

	resists = { energy = 20, earth = -10, holy = 10, death = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 230 } },
		{ element = "earth", damage = { 40, 130 }, chance = 15, range = 5, effect = "poison hit", missile = "poison" },
		{ element = "fire", damage = { 40, 110 }, chance = 12, radius = 3, effect = "fire area" },
	},

	armor = 35, defense = 35, mitigation = 1.22,
})
