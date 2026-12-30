monster("Deepling Brawler", {
	health = 380, experience = 260, speed = 85,
	outfit = { look = 470 },
	corpse = 12685,
	prey = false,

	bestiary = {
		number = 859, class = "aquatic", kills = { 50, 500, 1000 }, points = 25, stars = 3, occurrence = "uncommon",
		places = "Fiehonja.",
	},

	flees_below = 20, steady = 95,
	avoids = { "energy", "poison" },
	side = "deepling", fights = { "player", "deathling" },

	says = { "?" },

	loot = {
		{ "gold coin", chance = 96, count = 44 },
		{ 3578, chance = 14.9, count = 3 }, -- fish
		{ "deepling scales", chance = 9.81 },
		{ "eye of a deepling", chance = 6.5 },
		{ "heavy trident", chance = 0.994 },
		{ "fish fin", chance = 0.68 },
		{ "small emerald", chance = 0.559 },
	},

	resists = { energy = -10, earth = -10, fire = 100, ice = 100 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 100 }, effect = "blood" },
		{ element = "drown", damage = { 60, 120 }, chance = 15, range = 7, effect = "energy loss", missile = "spear" },
	},

	armor = 18, defense = 18, mitigation = 1.14,
})
