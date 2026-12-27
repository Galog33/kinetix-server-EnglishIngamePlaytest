monster("Troll Guard", {
	health = 60, experience = 25, speed = 63,
	outfit = { look = 281 },
	corpse = 861,
	pushable = true, pushes_items = false, pushes_creatures = false, prey = false,

	bestiary = {
		number = 745, class = "humanoid", kills = { 1, 3, 5 }, points = 30, stars = 2, occurrence = "very rare",
		places = "Rookgaard and in Thais during raids",
	},

	retarget = { every = 5, chance = 20 },
	prefers = { nearest = 100 },
	flees_below = 17,
	avoids = { "fire", "energy", "poison" },

	loot = {
		{ 3003, chance = 10 }, -- rope
		{ "gold coin", chance = 58, count = 12 },
		{ "studded club", chance = 3 },
		{ "meat", chance = 14, count = 2 },
	},

	resists = { energy = 20, earth = -10, holy = 10, death = -10 },

	attacks = {
		{ "melee", damage = { 0, 9 } },
	},

	armor = 4, defense = 2, mitigation = 0.15,
})
