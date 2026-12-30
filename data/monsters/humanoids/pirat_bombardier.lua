monster("Pirat Bombardier", {
	health = 2300, experience = 1700, speed = 185,
	outfit = { look = 1346, head = 57, body = 125, legs = 86, feet = 67, addons = 2 },
	corpse = 35384,
	shy = true,

	bestiary = {
		number = 2038, class = "humanoid", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Pirat Mine, The Wreckoning",
	},

	steady = 70,
	avoids = { "poison" },

	says = { "Dead men tell no tales!", "Fire in the hole!", "Arrghh!" },

	loot = {
		{ "great mana potion", chance = 30, count = 2 },
		{ "pirate coin", chance = 7, count = 10 },
		{ "terra boots", chance = 6 },
		{ "pirat's tail", chance = 4 },
		{ "mouldy powder", chance = 4 },
		{ "magma boots", chance = 3 },
		{ 23529, chance = 2 }, -- ring of blue plasma
		{ "wood cape", chance = 1.77 },
		{ "lightning boots", chance = 1.57 },
	},

	resists = { physical = -10, energy = 10, earth = -20 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 350 } },
		{ "energy beam", damage = { 80, 160 }, chance = 10 },
		{ "energy wave", damage = { 35, 75 }, chance = 10 },
	},

	armor = 65, defense = 20, mitigation = 2.9,
	defenses = {
		{ heals = { 30, 60 }, chance = 10, effect = "blue magic" },
	},
})
