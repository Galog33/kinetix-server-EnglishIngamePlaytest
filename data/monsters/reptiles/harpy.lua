monster("Harpy", {
	health = 7700, experience = 5720, speed = 175,
	outfit = { look = 1604 },
	corpse = 42222,


	bestiary = {
		number = 2340, class = "bird", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Ingol",
	},

	prefers = { nearest = 100 },
	distance = 3,

	says = { "Blood will flow!", "Shriek!", "Screech!" },

	loot = {
		{ "platinum coin", chance = 67.645, count = 25 },
		{ "harpy feathers", chance = 6.216 },
		{ "violet crystal shard", chance = 4.338 },
		{ "blue crystal shard", chance = 4.19 },
		{ "great spirit potion", chance = 2.747, count = 3 },
		{ "gold ring", chance = 1.591 },
		{ "wand of defiance", chance = 1.591 },
		{ "focus cape", chance = 1.443 },
		{ "violet gem", chance = 1.11 },
		{ "ornate crossbow", chance = 0.462 },
		{ "shockwave amulet", chance = 0.435 },
		{ "magic plate armor", chance = 0.407 },
		{ "crystalline sword", chance = 0.255 },
	},

	resists = { physical = -5, energy = 25, earth = 10, fire = -5, ice = -10, death = -5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 345 } },
		{ element = "physical", damage = { 296, 350 }, chance = 30, range = 3, effect = "big scratch" },
		{ "energy ring", damage = { 280, 350 }, chance = 20 },
		{ "energy chain", damage = { 155, 249 }, chance = 20, range = 3 },
		{ element = "energy", damage = { 310, 405 }, chance = 25, length = 5, spread = 3, effect = "blue sound" },
		{ element = "energy", damage = { 320, 420 }, chance = 30, range = 7, radius = 4, effect = "energy hit", aim = "target" },
		{ element = "earth", damage = { 425, 545 }, chance = 20 },
	},

	armor = 58, defense = 50, mitigation = 2.94,
})
