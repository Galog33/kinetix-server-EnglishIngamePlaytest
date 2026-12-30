monster("Ghoul", {
	health = 100, experience = 85, speed = 72,
	outfit = { look = 18 },
	corpse = 5976,
	mana = 450, summonable = true, convinceable = true, illusionable = true, pushes_creatures = false,

	bestiary = {
		number = 18, class = "undead", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Ancient Temple in the Skeleton area, way to Mintwallin, Old Mintwallin Quest, Alatar Lake, Magician Tower, Mount Sternum Undead Cave, Ghostlands, Hellgate, Maze of Lost Souls, below Point of No Return in Outlaw Camp, Plains of Havoc in Necromant House, Drefia and Drefia's underground caves, Edron ghoul hill, Venore Amazon Camp underground, Venore Swamp Troll cave, Ghostship between Venore and Darashia, Triangle Tower, Dark Cathedral, Ankrahmun tombs, Isle of the Kings, Treasure Island, Nargor Undead Cave, Helheim, Lion's Rock, The Witches' Cliff (only accessible during a quest) and a cave northeast of Ab'Dendriel. Also found behind a wall in both Rookgaard and Paradox Tower, although they cannot be reached.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },

	loot = {
		{ "gold coin", chance = 68, count = 30 },
		{ "rotten piece of cloth", chance = 14.47 },
		{ "worm", chance = 9.6, count = 2 },
		{ "ghoul snack", chance = 5.13 },
		{ 2920, chance = 5 }, -- torch
		{ 23986, chance = 2.26 }, -- heavy old tome
		{ "scale armor", chance = 1 },
		{ "brown piece of cloth", chance = 1 },
		{ "viking helmet", chance = 0.99 },
		{ "pile of grave earth", chance = 0.95 },
		{ 3114, chance = 0.24 }, -- skull
		{ 3052, chance = 0.18 }, -- life ring
		{ "stone skin amulet", chance = 0.0248 },
	},

	resists = { energy = 30, earth = 20, ["life drain"] = 100, drown = 100, ice = 10, holy = -25, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 70 } },
		{ element = "life drain", damage = { 15, 27 }, chance = 10, range = 1, radius = 1, effect = "small clouds", aim = "target" },
	},

	armor = 8, defense = 15, mitigation = 0.68,
	defenses = {
		{ heals = { 9, 15 }, chance = 5, effect = "blue magic" },
	},
})
