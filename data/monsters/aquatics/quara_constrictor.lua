monster("Quara Constrictor", {
	health = 450, experience = 380, speed = 190,
	outfit = { look = 46 },
	corpse = 6065,
	light = { level = 2, color = 35 },
	illusionable = true, pushes_creatures = false,

	bestiary = {
		number = 239, class = "aquatic", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Calassa, Frozen Trench underwater sites, Yalahar (Sunken Quarter).",
	},

	retarget = { every = 4, chance = 5 },
	prefers = { nearest = 100 },
	flees_below = 45,
	avoids = { "energy", "poison" },

	says = { "Boohaa!", "Tssss!", "Gluh! Gluh!", "Gaaahhh!" },

	loot = {
		{ "gold coin", chance = 87.5, count = 100 },
		{ "quara tentacle", chance = 14.52 },
		{ "longsword", chance = 6.931 },
		{ "shrimp", chance = 5.14, count = 5 },
		{ "brass armor", chance = 4.81 },
		{ "small amethyst", chance = 3.06 },
		{ "fish fin", chance = 0.49 },
	},

	resists = { energy = -25, earth = -10, fire = 100, ["life drain"] = 100, drown = 100, ice = 100 },
	immune = { "paralysis" },

	attacks = {
		{ "melee", damage = { 0, 150 }, over_time = { condition = "poison", total = 20, every = 4 }, effect = "blood" },
		{ element = "life drain", damage = { 50, 90 }, chance = 10, radius = 3, effect = "hit area" },
		{ "quara constrictor freeze", chance = 10 },
		{ element = "ice", damage = { 40, 70 }, chance = 10, range = 7, radius = 4, effect = "ice attack" },
		{ "quara constrictor electrify", chance = 10, range = 1 },
	},

	armor = 14, defense = 20, mitigation = 0.94,
})
