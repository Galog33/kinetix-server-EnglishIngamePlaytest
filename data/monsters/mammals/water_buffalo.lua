monster("Water Buffalo", {
	health = 390, experience = 20, speed = 75,
	outfit = { look = 523, addons = 3 },
	corpse = 17421,
	pushable = true, pushes_items = false, prey = false,

	bestiary = {
		number = 872, class = "mammal", kills = { 2, 3, 5 }, points = 30, stars = 2, occurrence = "very rare",
		places = "It raids every four hours, starting at server save, in groups of one to three at various places around Venore swamp, especially near the southern production site.",
	},

	prefers = { nearest = 100 },
	steady = 80,
	avoids = { "fire", "energy", "poison" },

	says = { "Gnarrr!", "Gnoorr!", "Mrrr!", "<snort>" },

	loot = {
		{ "gold coin", count = 20 },
		{ "meat", chance = 33.6, count = 4 },
		{ "ham", chance = 31.3, count = 3 },
	},

	resists = { physical = 20 },

	attacks = {
		{ "melee", damage = { 0, 30 } },
	},

	armor = 35, defense = 5, mitigation = 1.65,
})
