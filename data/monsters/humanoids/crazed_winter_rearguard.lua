monster("Crazed Winter Rearguard", {
	health = 5200, experience = 4700, speed = 200,
	outfit = { look = 1136, head = 47, body = 7, feet = 85 },
	corpse = 30127,

	bestiary = {
		number = 1731, class = "humanoid", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Court of Winter, Dream Labyrinth.",
	},

	avoids = { "fire", "energy", "poison" },

	says = { "Where am I? Lost, lost, lost!!!", "I am getting crazy here! Wa wa wahhh!!!" },

	loot = {
		{ "platinum coin", chance = 86, count = 5 },
		{ "red crystal fragment", chance = 2 },
		{ 3039, chance = 0.33 }, -- red gem
		{ "ice rapier", chance = 17.2 },
		{ "ultimate health potion", chance = 16.85 },
		{ "great spirit potion", chance = 15.78 },
		{ 30058, chance = 9, count = 2 }, -- ice flower
		{ "life crystal", chance = 7.9 },
		{ "dream essence egg", chance = 8.75 },
		{ "elven astral observer", chance = 7.6 },
		{ "glacier mask", chance = 6 },
		{ "moonlight rod", chance = 5.4 },
		{ "small enchanted sapphire", chance = 4.7, count = 7 },
		{ "northwind rod", chance = 2.36 },
		{ "glacier amulet", chance = 2.93 },
		{ "hailstorm rod", chance = 2.66 },
		{ "glacier robe", chance = 1.93 },
		{ "cyan crystal fragment", chance = 2.1 },
		{ "elven amulet", chance = 1.26 },
		{ "blue gem", chance = 0.33 },
	},

	resists = { energy = -15, earth = -20, fire = -20, ice = 40, death = 20 },
	reflects = { ice = 70 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 400 } },
		{ element = "ice", damage = { 100, 300 }, every = 2.5, chance = 20, range = 5, radius = 1, effect = "ice area", aim = "target" },
		{ element = "ice", damage = { 100, 300 }, every = 3, chance = 25, length = 4, effect = "giant ice" },
		{ element = "ice", damage = { 250, 300 }, every = 3.5, chance = 25, radius = 3, effect = "ice area" },
	},

	armor = 76, defense = 20, mitigation = 3.36,
})
