monster("Skeleton", {
	health = 50, experience = 35, speed = 77,
	outfit = { look = 33 },
	race = "undead",
	corpse = 5972,
	mana = 300, summonable = true, convinceable = true, illusionable = true, pushable = true, pushes_items = false, pushes_creatures = false,

	bestiary = {
		number = 33, class = "undead", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "In many dungeons around Tibia, like the Ancient Temple and Ghostlands. Also found in Rookgaard tombs and north east of Port Hope, in the jungle of Tiquanda, beneath Fenrock and in the desert Tombs, Vengoth Castle.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },

	loot = {
		{ 3115, chance = 49.1 }, -- bone
		{ "gold coin", chance = 43.9, count = 10 },
		{ 2920, chance = 10 }, -- torch
		{ "pelvis bone", chance = 9.94 },
		{ 2920, chance = 9.88 }, -- torch
		{ "viking helmet", chance = 7.52 },
		{ "hatchet", chance = 4.85 },
		{ "mace", chance = 4.85 },
		{ 3264, chance = 1.94 }, -- sword
		{ 23986, chance = 1.88 }, -- heavy old tome
		{ "brass shield", chance = 0.984 },
	},

	resists = { ["life drain"] = 100, drown = 100, holy = -25, death = 100 },

	attacks = {
		{ "melee", damage = { 0, 20 } },
		{ element = "life drain", damage = { 7, 13 }, chance = 15, range = 1 },
	},

	armor = 2, defense = 10, mitigation = 0.35,
})
