monster("Stonerefiner", {
	health = 800, experience = 500, speed = 110,
	outfit = { look = 1032 },
	corpse = 27536,
	prey = false,

	bestiary = {
		number = 1525, class = "reptile", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Corym Mines.",
	},

	avoids = { "fire" },

	says = { "knak knak knak", "nomnomnom" },

	loot = {
		{ "platinum coin", chance = 50.93, count = 4 },
		{ "rare earth", chance = 39.75, count = 2 },
		{ 12600, chance = 27.98, count = 5 }, -- coal
		{ "glob of acid slime", chance = 23.68 },
		{ "stonerefiner's skull", chance = 20.11 },
		{ "poisonous slime", chance = 20.04, count = 3 },
		{ "half-digested stones", chance = 15.21, count = 5 },
	},

	resists = { physical = -20, earth = 20, fire = -10, ice = -20 },
	immune = { "paralysis" },

	attacks = {
		{ "melee", damage = { 0, 100 } },
		{ "berserk", damage = { 0, 70 }, chance = 15 },
		{ "stone shower rune", damage = { 40, 80 }, chance = 10, range = 7 },
	},

	armor = 20, defense = 45,
})
