monster("Bulltaur Alchemist", {
	description = "a Bulltaur Alchemist",
	health = 5690, experience = 4500, speed = 160,
	outfit = { look = 1718 },
	corpse = 44713,

	bestiary = {
		number = 2448, class = "humanoid", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Bulltaurs Lair",
	},

	retarget = { every = 2, chance = 10 },
	prefers = { nearest = 80, weakest = 10, most_harmful = 10 },

	says = {
		"Your misfortune is setteled!",
		"Soon I will harvest you for ingredients!",
		"I have just the solution for this problem!",
	},

	loot = {
		{ 3035, chance = 46.375, count = 30 },
		{ 44736, chance = 13.711 },
		{ 44739, chance = 8.252 },
		{ 44740, chance = 5.63 },
		{ 239, chance = 4.986 },
		{ 9058, chance = 3.181 },
		{ 7643, chance = 2.45 },
		{ 238, chance = 1.805 },
		{ 3036, chance = 1.676 },
		{ 23373, chance = 1.246 },
		{ 3041, chance = 0.903 },
		{ 3063, chance = 0.903 },
		{ 21168, chance = 0.903 },
		{ 32769, chance = 0.602 },
		{ 10438, chance = 0.559 },
	},

	resists = { physical = 30, earth = -20, ice = 15, holy = -5, death = -5 },
	immune = { "paralysis", "invisibility", "drunkenness" },

	attacks = {
		{ "melee", damage = { 120, 270 } },
		{ element = "energy", damage = { 300, 420 }, chance = 20, radius = 3, effect = "red smoke", aim = "target" },
		{ element = "energy", damage = { 280, 400 }, chance = 20, range = 4, radius = 4, effect = "purple smoke", missile = "energy ball", aim = "target" },
		{ "bulltaur avalanche", damage = { 350, 450 }, chance = 20 },
	},

	armor = 67, defense = 67, mitigation = 2.11,
})
