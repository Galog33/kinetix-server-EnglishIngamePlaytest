monster("Pirat Mate", {
	health = 3200, experience = 2400, speed = 175,
	outfit = { look = 1346, body = 95, legs = 95, feet = 113, addons = 3 },
	corpse = 35388,
	shy = true,

	bestiary = {
		number = 2039, class = "humanoid", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "The Wreckoning",
	},

	flees_below = 50, steady = 70,
	avoids = { "poison" },

	loot = {
		{ "pirate coin", chance = 10, count = 10 },
		{ "cyan crystal fragment", chance = 10 },
		{ "small diamond", chance = 10 },
		{ "red crystal fragment", chance = 10 },
		{ "mouldy powder", chance = 9 },
		{ "pirat's tail", chance = 7 },
		{ 3039, chance = 6 }, -- red gem
		{ "fire sword", chance = 5 },
		{ "small emerald", chance = 5 },
		{ "onyx chip", chance = 4 },
		{ "shark fins", chance = 4 },
		{ "yellow gem", chance = 3 },
		{ "ice rapier", chance = 3 },
		{ "green crystal shard", chance = 2 },
		{ "small treasure chest", chance = 2 },
	},

	resists = { energy = 30, earth = -30 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 400 } },
		{ "energy beam", damage = { 150, 210 }, chance = 10 },
		{ "energy wave", damage = { 80, 140 }, chance = 10 },
	},

	armor = 75, defense = 20, mitigation = 1.94,
	defenses = {
		{ heals = { 30, 60 }, chance = 10, effect = "blue magic" },
	},
})
