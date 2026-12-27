monster("Many Faces", {
	health = 30000, experience = 18870, speed = 215,
	outfit = { look = 1296 },
	race = "undead",
	corpse = 33805,
	pushes_creatures = false,

	bestiary = {
		number = 1927, class = "demon", kills = { 200, 2000, 5000 }, points = 100, stars = 5,
		places = "Mirrored Nightmare.",
	},

	retarget = false,
	avoids = { "fire", "energy", "poison" },
	events = { "FourthTaintBossesPrepareDeath" },

	says = { "I have a head start.", "Look into my eyes! No, the other ones!", "The mirrors can't contain the night!" },

	loot = {
		{ "crystal coin", chance = 76.71 },
		{ "ultimate health potion", chance = 14.92, count = 7 },
		{ "apron", chance = 7.99 },
		{ "hailstorm rod", chance = 7.61 },
		{ "stone skin amulet", chance = 5.78 },
		{ "green gem", chance = 5.71 },
		{ "northwind rod", chance = 5.63 },
		{ "sacred tree amulet", chance = 5.56 },
		{ "violet gem", chance = 5.1 },
		{ "blue gem", chance = 5.02 },
		{ 23533, chance = 4.87 }, -- ring of red plasma
		{ 33932, chance = 3.5 }, -- head many faces
		{ "glacier shoes", chance = 2.51 },
		{ "glacier robe", chance = 2.13 },
		{ "gruesome fan", chance = 0.61 },
		{ "glacial rod", chance = 0.61 },
		{ "bag you desire", chance = 0.015 },
	},

	resists = { fire = -5, ice = 30, holy = 50, death = -30 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1300 } },
		{ element = "ice", damage = { 1220, 1400 }, every = 4, chance = 33, range = 7, effect = "ice attack", missile = "snowball" },
		{ element = "ice", damage = { 1000, 1450 }, every = 5, chance = 44, range = 7, radius = 5, effect = "ice area", missile = "ice", aim = "target" },
		{ element = "holy", damage = { 1050, 1300 }, every = 9.5, chance = 59, radius = 4, effect = "holy area" },
		{ "extended holy chain", damage = { 1150, 1300 }, every = 10, chance = 59, range = 7 },
		{ "destroy magic walls", every = 1, chance = 30 },
	},

	armor = 105, defense = 105, mitigation = 3.34,

	on_think = function(monster, interval)
		monster:tryTeleportToPlayer("Hands off my comrades!")
	end,
})
