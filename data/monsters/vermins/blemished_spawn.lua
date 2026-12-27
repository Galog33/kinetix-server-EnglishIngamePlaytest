monster("Blemished Spawn", {
	health = 9000, experience = 5300, speed = 140,
	outfit = { look = 1401 },
	corpse = 36701,
	light = { level = 3, color = 66 },

	bestiary = {
		number = 2093, class = "vermin", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Antrum of the Fallen.",
	},

	retarget = { every = 4, chance = 15 },
	distance = 4, steady = 80,
	avoids = { "fire" },

	loot = {
		{ "platinum coin", chance = 63, count = 25 },
		{ "terra rod", chance = 23.877 },
		{ "blemished spawn abdomen", chance = 8.721 },
		{ "cyan crystal fragment", chance = 7.578, count = 3 },
		{ "violet crystal shard", chance = 6.642, count = 3 },
		{ "hailstorm rod", chance = 4.995 },
		{ "blue crystal shard", chance = 5.67, count = 3 },
		{ "knight axe", chance = 4.275 },
		{ "dragonbone staff", chance = 3.555 },
		{ "violet gem", chance = 4.194 },
		{ "yellow gem", chance = 4.104 },
		{ "wand of starstorm", chance = 3.771 },
		{ "northwind rod", chance = 4.788 },
		{ "blemished spawn head", chance = 4.356 },
		{ "sacred tree amulet", chance = 3.6 },
		{ "springsprout rod", chance = 4.149 },
		{ "diamond sceptre", chance = 3.555 },
		{ 281, chance = 3.213 }, -- giant shimmering pearl (green)
		{ "ice rapier", chance = 3.555 },
		{ 3289, chance = 3.384 }, -- staff
		{ "wand of cosmic energy", chance = 3.258 },
		{ "blemished spawn tail", chance = 3.177 },
		{ "fur armor", chance = 1.224 },
	},

	resists = { earth = 10, fire = -15, death = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 300 }, over_time = { condition = "poison", total = 340, every = 4 } },
		{ element = "earth", damage = { 510, 610 }, chance = 30, range = 7, radius = 3, effect = "poison hit", missile = "poison", aim = "target" },
		{ element = "earth", damage = { 700, 750 }, chance = 40, radius = 4, effect = "poison hit" },
	},

	armor = 61, defense = 61, mitigation = 1.6,
	defenses = {
		{ heals = { 225, 380 }, chance = 10, effect = "blue magic" },
	},
})
