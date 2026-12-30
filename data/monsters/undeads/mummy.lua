monster("Mummy", {
	health = 240, experience = 150, speed = 75,
	outfit = { look = 65 },
	race = "undead",
	corpse = 6004,
	illusionable = true, pushes_creatures = false,

	bestiary = {
		number = 65, class = "undead", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Drefia, Darama's Dark Pyramid, Draconia, Mount Sternum Undead Cave, Green Claw Swamp, Venore Amazon Camp underground, Helheim, Upper Spike, all Tombs, Dark Cathedral, Lion's Rock.",
	},

	prefers = { nearest = 100 },
	avoids = { "fire", "energy" },

	says = {
		"I will ssswallow your sssoul!",
		"Mort ulhegh dakh visss.",
		"Flesssh to dussst!",
		"I will tassste life again!",
		"Ahkahra exura belil mort!",
		"Yohag Sssetham!",
	},

	loot = {
		{ "gold coin", chance = 38, count = 80 },
		{ "worm", chance = 19, count = 3 },
		{ "flask of embalming fluid", chance = 11.69 },
		{ "gauze bandage", chance = 10 },
		{ 3046, chance = 5.8 }, -- magic light wand
		{ "strange talisman", chance = 5 },
		{ "silver brooch", chance = 4 },
		{ 3007, chance = 1.5 }, -- crystal ring
		{ "black pearl", chance = 1 },
		{ "yellow piece of cloth", chance = 0.9 },
		{ "poison dagger", chance = 0.45 },
		{ "black shield", chance = 0.17 },
		{ "silver amulet", chance = 0.1 },
		{ "stone skin amulet", chance = 0.0951 },
		{ "mini mummy", chance = 0.01 },
	},

	resists = { earth = 100, ["life drain"] = 100, drown = 100, ice = 20, holy = -25, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 85 }, over_time = { condition = "poison", total = 4, every = 4 } },
		{ element = "death", damage = { 30, 40 }, chance = 20, range = 1, effect = "small clouds" },
		{ slows = { by = 0.226, lasts = 10 }, chance = 15, range = 7, effect = "red magic" },
	},

	armor = 14, defense = 15, mitigation = 0.93,
})
