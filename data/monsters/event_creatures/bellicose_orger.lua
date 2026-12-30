-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Bellicose Orger", {
	health = 700, experience = 500, speed = 126,
	outfit = { look = 1255, head = 79, body = 6, legs = 94, feet = 2, addons = 2 },
	corpse = 32109,
	prey = false,

	bestiary = {
		number = 1858, class = "giant", kills = { 50, 500, 1000 }, points = 25, stars = 3, occurrence = "rare",
		places = "Orcsoberfest Island.",
	},

	flees_below = 15, avoids = { "fire", "energy", "poison" },

	loot = {
		{ 3035, chance = 50.28 }, -- platinum coin
		{ "leather helmet", chance = 14.04 },
		{ "leather legs", chance = 11.27 },
		{ 3051, chance = 4.36 }, -- energy ring
		{ "dark armor", chance = 3.4 },
		{ "cape", chance = 1.36 },
		{ "dark shield", chance = 1.28 },
		{ "glorious axe", chance = 1.25 },
		{ "metal spats", chance = 1.23 },
		{ "battle axe", chance = 0.55 },
		{ "decorative blue sheet", chance = 0.02 },
		{ "decorative red sheet", chance = 0.02 },
		{ "decorative green sheet", chance = 0.01 },
	},

	resists = { energy = 20, earth = -10, holy = 10, death = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 280 } },
		{ element = "earth", damage = { 60, 170 }, chance = 15, range = 5, effect = "poison hit", missile = "poison" },
		{ element = "fire", damage = { 60, 150 }, chance = 12, radius = 3, effect = "fire area" },
	},

	armor = 35, defense = 35, mitigation = 1.22,
})
