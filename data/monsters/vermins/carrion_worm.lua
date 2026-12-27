monster("Carrion Worm", {
	health = 145, experience = 70, speed = 65,
	outfit = { look = 192 },
	corpse = 6069,
	mana = 380, convinceable = true, pushes_creatures = false,

	bestiary = {
		number = 251, class = "vermin", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Edron, Cormaya, Drillworm Caves, Venore Swamps, Liberty Bay, Vandura, Hellgate, Fibula Dungeon, Stonehome, Kazordoon, Darashia Rotworm Caves, Port Hope, Ancient Temple, Fenrock, Arena and Zoo Quarter.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	steady = 80,
	avoids = { "fire", "energy", "poison" },

	loot = {
		{ "gold coin", chance = 50, count = 45 },
		{ "meat", chance = 9.46, count = 2 },
		{ "worm", chance = 2.1, count = 2 },
		{ "carrion worm fang", chance = 10 },
		{ 12600, chance = 0.21 }, -- coal
	},

	resists = { energy = 10, earth = 20, fire = -5, ice = -5 },

	attacks = {
		{ "melee", damage = { 0, 45 } },
	},

	armor = 8, defense = 15, mitigation = 0.38,
})
