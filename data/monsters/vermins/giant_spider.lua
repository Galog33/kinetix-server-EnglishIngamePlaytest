monster("Giant Spider", {
	health = 1300, experience = 900, speed = 120,
	outfit = { look = 38 },
	race = "venom",
	corpse = 5977,

	bestiary = {
		number = 38, class = "vermin", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Plains of Havoc, Point of no Return in Outlaw Camp, Ghostlands, Hellgate, Mintwallin Secret Laboratory, Mad Mage Room deep below Ancient Temple, Mount Sternum Undead Cave, Green Claw Swamp, Maze of Lost Souls, Crusader Helmet Quest in the Dwarf Mines, Mushroom Gardens, west Drillworm Caves, Edron Hero Cave, Edron Orc Cave, on a hill near Drefia, on a hill north-west of Ankrahmun (inaccessible), Forbidden Lands, Deeper Banuta, Malada, Ramoa, Arena and Zoo Quarter, second floor up of Cemetery Quarter, beneath Fenrock, Vengoth Castle, Vandura Mountain, in a cave in Robson Isle, Chyllfroest, Spider Caves, second floor of Krailos Spider Lair, Caverna Exanima.",
	},

	prefers = { nearest = 70, weakest = 20, random = 10 },
	steady = 70,
	avoids = { "fire" },

	loot = {
		{ "gold coin", chance = 99.99, count = 195 },
		{ 3053, chance = 0.71 }, -- time ring
		{ "platinum amulet", chance = 0.28 },
		{ "two handed sword", chance = 5.1 },
		{ "steel helmet", chance = 4.98 },
		{ "plate armor", chance = 9.98 },
		{ "knight armor", chance = 0.5 },
		{ "knight legs", chance = 0.84 },
		{ "poison arrow", chance = 11.95, count = 12 },
		{ "plate legs", chance = 8.333 },
		{ "spider silk", chance = 1.99 },
		{ "strong health potion", chance = 3.55 },
		{ "lightning headband", chance = 0.27 },
	},

	resists = { energy = 20, earth = 100, fire = -10, ice = 20 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 300 }, over_time = { condition = "poison", total = 160, every = 4 } },
		{ leaves = "poison field", chance = 10, range = 7, radius = 1, missile = "poison", aim = "target" },
		{ element = "earth", damage = { 40, 70 }, chance = 10, range = 7, radius = 1, missile = "poison", aim = "target" },
	},

	armor = 30, mitigation = 1.04,
	defenses = {
		{ hastens = { by = 0.39, lasts = 5 }, chance = 15, effect = "red magic" },
	},

	summons = {
		most = 2,
		{ "Poison Spider", chance = 10 },
	},
})
