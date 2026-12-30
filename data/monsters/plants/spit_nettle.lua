monster("Spit Nettle", {
	health = 150, experience = 20, speed = 39,
	outfit = { look = 221 },
	race = "venom",
	corpse = 6062,
	pushes_items = false, pushes_creatures = false,

	bestiary = {
		number = 221, class = "plant", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Tiquanda, Trapwood, the outskirts of Chor and Forbidden Lands, Alchemist Quarter in Yalahar, Tiquanda Laboratory.",
	},

	retarget = { every = 4, chance = 20 },
	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },

	loot = {
		{ "shadow herb", chance = 11.08 },
		{ "gold coin", chance = 10.75, count = 5 },
		{ "nettle spit", chance = 9.62 },
		{ "sling herb", chance = 5.68, count = 2 },
		{ "nettle blossom", chance = 0.97 },
		{ "grave flower", chance = 0.945 },
		{ "seeds", chance = 0.326 },
	},

	resists = { energy = 100, earth = 100, fire = -10, ice = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ element = "earth", damage = { 15, 40 }, every = 1, chance = 20, range = 7, missile = "poison" },
		-- poison
		{ over_time = { condition = "poison", total = { 40, 100 }, every = 2 }, chance = 15, range = 7, missile = "poison" },
	},

	armor = 12, mitigation = 1.35,
	defenses = {
		{ heals = { 8, 16 }, chance = 10, effect = "blue magic" },
	},
})
