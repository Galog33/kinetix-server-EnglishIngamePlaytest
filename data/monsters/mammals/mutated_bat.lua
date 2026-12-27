monster("Mutated Bat", {
	health = 900, experience = 750, speed = 93,
	outfit = { look = 307 },
	corpse = 8915,

	bestiary = {
		number = 509, class = "mammal", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Cemetery Quarter (around 10 underground on the west side along with banshees, and 4 bats on the church roof), Alchemist Quarter (4 found on top of roofs), Arena and Zoo Quarter (2 under the arena with other mutated creatures), Razzachai, Northern Zao Plantations, Souleater Mountains, Middle Spike, Vengoth and Vengoth Castle.",
	},

	prefers = { nearest = 100 },
	flees_below = 300,
	avoids = { "fire", "energy" },

	says = { "Shriiiiiek" },

	loot = {
		{ "black pearl", chance = 0.72, count = 3 },
		{ "gold coin", chance = 92.5, count = 130 },
		{ "small amethyst", chance = 0.5, count = 2 },
		{ 3051, chance = 0.99 }, -- energy ring
		{ "battle shield", chance = 7.76 },
		{ "black shield", chance = 0.07 },
		{ "obsidian lance", chance = 7.26 },
		{ "star herb", chance = 5.06 },
		{ "bat wing", chance = 4.9, count = 2 },
		{ "mercenary sword", chance = 0.11 },
		{ 8894, chance = 12.53 }, -- heavily rusted armor
		{ 8895, chance = 12.53, count = 2 }, -- rusted armor
		{ "batwing hat", chance = 0.08 },
		{ "mutated bat ear", chance = 4.9 },
	},

	resists = { earth = 100, drown = 100, death = 100 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 168 }, over_time = { condition = "poison", total = 120, every = 4 } },
		{ element = "earth", damage = { 70, 180 }, chance = 15, range = 7, missile = "poison" },
		{ element = "drown", damage = { 30, 90 }, chance = 15, radius = 6, effect = "white sound" },
		{ "mutated bat curse", chance = 10 },
		-- poison
		{ over_time = { condition = "poison", total = { 190, 240 }, every = 2 }, chance = 15, length = 4, spread = 3, effect = "poison area" },
	},

	armor = 19, defense = 20, mitigation = 1.74,
	defenses = {
		{ heals = { 80, 95 }, chance = 10, effect = "blue magic" },
	},
})
