monster("Rotworm", {
	health = 65, experience = 40, speed = 58,
	outfit = { look = 26 },
	corpse = 5967,
	mana = 305, convinceable = true, pushes_items = false, pushes_creatures = false,

	bestiary = {
		number = 26, class = "vermin", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Almost everywhere, like Ancient Temple, Vandura, Folda dungeon, Fibula Dungeon, caves connecting Edron and Cormaya, Venore Swamp Troll cave, Thais Troll cave, Ferngrims Gate, Dwarf Mines, Hellgate, below the graves in eastern Rookgaard, spider cave in western Rookgaard, cave northeast of Ab'Dendriel, Darashia Rotworm Caves, Liberty Bay, Fenrock, below Green Claw Swamp and some other places.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	steady = 70,
	avoids = { "fire", "energy", "poison" },

	loot = {
		{ "gold coin", chance = 71.76, count = 17 },
		{ 3264, chance = 3 }, -- sword
		{ "mace", chance = 4.5 },
		{ "meat", chance = 20 },
		{ "ham", chance = 20.12 },
		{ "worm", chance = 3, count = 3 },
		{ "lump of dirt", chance = 10 },
		{ "legion helmet", chance = 1.89 },
	},

	attacks = {
		{ "melee", damage = { 0, 40 } },
	},

	armor = 8, defense = 10, mitigation = 0.28,
})
