monster("Carniphila", {
	health = 255, experience = 150, speed = 55,
	outfit = { look = 120 },
	race = "venom",
	corpse = 6047,

	bestiary = {
		number = 120, class = "plant", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Deep inside the Tiquanda Jungle including Tiquanda Laboratory and a small cave, Forbidden Lands, Deeper Banuta, Arena and Zoo quarter in Yalahar.",
	},

	prefers = { nearest = 70, most_harmful = 30 },
	avoids = { "fire", "energy" },

	loot = {
		{ "gold coin", chance = 90, count = 40 },
		{ "dark mushroom", chance = 7.692 },
		{ "carniphila seeds", chance = 4.166 },
		{ "corncob", chance = 0.89 },
		{ "shadow herb", chance = 0.88 },
		{ "seeds", chance = 0.49 },
		{ "sling herb", chance = 0.446, count = 2 },
		{ "carrot on a stick", chance = 0.107 },
	},

	resists = { energy = 10, earth = 100, fire = -20, ice = 20 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 100 }, over_time = { condition = "poison", total = 100, every = 4 } },
		{ element = "earth", damage = { 60, 95 }, chance = 15, range = 7, effect = "green rings", missile = "poison" },
		{ slows = { by = 0.8, lasts = 30 }, chance = 15, range = 7, effect = "green rings", missile = "poison" },
		{ element = "earth", damage = { 40, 130 }, chance = 10, radius = 3, effect = "poison area" },
	},

	armor = 22, defense = 15, mitigation = 0.8,
})
