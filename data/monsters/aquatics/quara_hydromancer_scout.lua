monster("Quara Hydromancer Scout", {
	health = 1100, experience = 800, speed = 95,
	outfit = { look = 47 },
	race = "undead",
	corpse = 6066,
	light = { level = 2, color = 35 },

	bestiary = {
		number = 244, class = "aquatic", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Malada, Hrodmir Quara Scout Caves, Quara Grotto, Oramond.",
	},

	prefers = { nearest = 100 },
	avoids = { "energy", "poison" },

	says = { "Qua hah tsh!", "Teech tsha tshul!", "Quara tsha Fach!", "Tssssha Quara!", "Blubber.", "Blup." },

	loot = {
		{ "gold coin", chance = 40, count = 90 },
		{ "gold coin", chance = 49, count = 50 },
		{ 3578, chance = 18.93, count = 3 }, -- fish
		{ "quara eye", chance = 12.72 },
		{ "shrimp", chance = 9.98, count = 4 },
		{ "small emerald", chance = 6, count = 2 },
		{ "white pearl", chance = 2.9 },
		{ "black pearl", chance = 2.65 },
		{ "fish fin", chance = 2.09 },
		{ "obsidian lance", chance = 1.53 },
		{ 3098, chance = 0.94 }, -- ring of healing
		{ "wand of cosmic energy", chance = 0.91 },
		{ "knight armor", chance = 0.52 },
	},

	resists = { energy = -10, earth = -10, fire = 100, ["life drain"] = 100, drown = 100, ice = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 80 }, over_time = { condition = "poison", total = 100, every = 4 }, effect = "blood" },
		{ element = "ice", damage = { 100, 180 }, chance = 10, length = 8, effect = "poison hit" },
		{ element = "ice", damage = { 90, 150 }, chance = 10, radius = 3, effect = "bubbles" },
		{ element = "life drain", damage = { 170, 240 }, chance = 10, length = 8, effect = "bubbles" },
		{ element = "life drain", damage = { 0, 170 }, chance = 15, range = 7, effect = "red magic" },
		{ slows = { by = 0.6, lasts = 15 }, chance = 15, range = 7, effect = "red magic" },
	},

	armor = 30, defense = 15, mitigation = 1.65,
	defenses = {
		{ heals = { 100, 120 }, chance = 15, effect = "blue magic" },
	},
})
