monster("Clomp", {
	health = 900, experience = 475, speed = 215,
	outfit = { look = 860 },
	corpse = 22742,

	bestiary = {
		number = 1174, class = "mammal", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Krailos Steppe.",
	},

	flees_below = 50,

	says = { "Snort!", "Grunt!", "Snarl!" },

	loot = {
		{ 22186, chance = 18.1, count = 3 }, -- raw meat
		{ 5925, chance = 7.79 }, -- hardened bone
		{ 10307, chance = 7.08 }, -- thick fur
		{ 3443, chance = 0.4 }, -- tusk shield
		{ 7432, chance = 0.2 }, -- furry club
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 40, 289 }, over_time = { condition = "fire", total = 6, every = 9 } },
	},

	armor = 45, defense = 20, mitigation = 2.99,
	defenses = {
		{ heals = { 80, 95 }, chance = 10, effect = "blue magic" },
	},
})
