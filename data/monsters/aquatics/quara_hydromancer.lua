monster("Quara Hydromancer", {
	health = 1100, experience = 950, speed = 245,
	outfit = { look = 47 },
	corpse = 6066,
	light = { level = 2, color = 35 },

	bestiary = {
		number = 243, class = "aquatic", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Calassa, Frozen Trench, Yalahar (Sunken Quarter).",
	},

	prefers = { nearest = 100 },
	avoids = { "energy", "poison" },

	says = { "Qua hah tsh!", "Teech tsha tshul!", "Quara tsha Fach!", "Tssssha Quara!", "Blubber.", "Blup." },

	loot = {
		{ "gold coin", chance = 50, count = 60 },
		{ "gold coin", chance = 40, count = 50 },
		{ "quara eye", chance = 15.93 },
		{ "white pearl", chance = 5.25 },
		{ "small emerald", chance = 5.111, count = 2 },
		{ "shrimp", chance = 4.545, count = 5 },
		{ "black pearl", chance = 3.15 },
		{ "great mana potion", chance = 2.88 },
		{ "fish fin", chance = 1.41 },
		{ 3098, chance = 1.218 }, -- ring of healing
		{ "wand of cosmic energy", chance = 0.98 },
		{ "knight armor", chance = 0.23 },
	},

	resists = { energy = -25, earth = -10, fire = 100, ["life drain"] = 100, drown = 100, ice = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 80 }, over_time = { condition = "poison", total = 100, every = 4 }, effect = "blood" },
		{ element = "ice", damage = { 100, 180 }, chance = 10, length = 8, effect = "bubbles" },
		{ element = "ice", damage = { 90, 150 }, chance = 10, radius = 3, effect = "bubbles" },
		{ element = "life drain", damage = { 170, 240 }, chance = 10, length = 8, effect = "poison hit" },
		{ element = "life drain", damage = { 0, 170 }, chance = 15, range = 7, effect = "red magic" },
		{ slows = { by = 0.6, lasts = 15 }, chance = 15, range = 7, effect = "red magic" },
	},

	armor = 30, defense = 15, mitigation = 1.04,
	defenses = {
		{ heals = { 100, 120 }, chance = 15, effect = "blue magic" },
	},
})
