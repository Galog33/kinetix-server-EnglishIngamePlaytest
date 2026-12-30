monster("Lavaworm", {
	health = 7500, experience = 6500, speed = 120,
	outfit = { look = 1394 },
	race = "fire",
	corpse = 36679,
	light = { level = 3, color = 205 },

	bestiary = {
		number = 2088, class = "vermin", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Grotto of the Lost.",
	},

	retarget = { every = 5, chance = 8 },

	says = { "Screeeeeeech!", "Ssssizzzzzzzle..." },

	loot = {
		{ "platinum coin", chance = 100, count = 18 },
		{ "gold ingot", chance = 20.8 },
		{ "violet crystal shard", chance = 12.504 },
		{ "violet gem", chance = 9.11 },
		{ "lavaworm spike roots", chance = 7.82, count = 3 },
		{ "blue crystal shard", chance = 4.81 },
		{ "lavaworm spikes", chance = 3.384 },
		{ "green gem", chance = 3.304 },
		{ "butterfly ring", chance = 2.496 },
		{ "underworld rod", chance = 2.336 },
		{ "lavaworm jaws", chance = 2.096 },
		{ "warrior helmet", chance = 1.248 },
		{ "wand of voodoo", chance = 1.248 },
		{ "crusader helmet", chance = 1.248 },
		{ "strange helmet", chance = 0.4 },
	},

	resists = { fire = 15, ice = -15, death = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 600 } },
		{ element = "death", damage = { 600, 760 }, every = 2.75, chance = 20, range = 5, effect = "death area", missile = "sudden death" },
		{ element = "fire", damage = { 700, 780 }, chance = 60, radius = 4, effect = "explosion hit" },
		{ element = "fire", damage = { 550, 700 }, every = 2.75, chance = 30, range = 5, radius = 3, effect = "explosion hit", missile = "fire", aim = "target" },
	},

	armor = 60, defense = 60, mitigation = 2.54,
})
