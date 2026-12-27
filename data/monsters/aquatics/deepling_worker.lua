monster("Deepling Worker", {
	health = 190, experience = 130, speed = 65,
	outfit = { look = 470 },
	corpse = 14094,
	pushes_items = false,

	bestiary = {
		number = 795, class = "aquatic", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Fiehonja, Coral mine.",
	},

	flees_below = 20, steady = 95,
	avoids = { "energy", "poison" },
	side = "deepling", fights = { "player", "deathling" },

	says = { "Qjell afar gou jey!" },

	loot = {
		{ "gold coin", chance = 75, count = 25 },
		{ 3578, chance = 12.02, count = 3 }, -- fish
		{ "deepling scales", chance = 6.95 },
		{ "heavy trident", chance = 0.51 },
		{ "fish fin", chance = 0.35 },
		{ "eye of a deepling", chance = 0.283 },
		{ "small emerald", chance = 0.11 },
	},

	resists = { energy = -10, earth = -10, fire = 100, drown = 100, ice = 100 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 80 }, effect = "blood" },
	},

	armor = 7, defense = 10, mitigation = 0.46,
})
