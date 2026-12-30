monster("Crustacea Gigantica", {
	health = 1600, experience = 1800, speed = 240,
	outfit = { look = 383 },
	corpse = 12344,
	prey = false,

	bestiary = {
		number = 697, class = "aquatic", kills = { 2, 3, 5 }, points = 50, stars = 3, occurrence = "very rare",
		places = "Calassa, Treasure Island , Seacrest Grounds. In the Seacrest Grounds the spawns are Varying Monster Spawns in which the common creature is an Abyssal Calamary. The chance to spawn a Crustacea Gigantica seems to be around 1%-2%.",
	},

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },

	says = { "Chrchrchr", "Klonklonk", "Chrrrrr", "Crunch crunch" },

	loot = {
		{ "gold coin", chance = 96, count = 100 },
		{ "gold coin", chance = 56, count = 75 },
		{ "strong mana potion", chance = 8.885 },
		{ "strong health potion", chance = 3.88 },
		{ "giant crab pincer", chance = 5, count = 2 },
		{ 3098, chance = 3 }, -- ring of healing
		{ "great mana potion", chance = 1.22 },
	},

	resists = { physical = 20, energy = -5, ice = 100, death = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 600 }, effect = "blood" },
	},

	armor = 40, defense = 45, mitigation = 1.44,
})
