monster("Quara Constrictor Scout", {
	health = 450, experience = 200, speed = 75,
	outfit = { look = 46 },
	corpse = 6065,
	light = { level = 2, color = 35 },
	mana = 600, convinceable = true, illusionable = true, pushes_creatures = false,

	bestiary = {
		number = 240, class = "aquatic", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Malada, Arena Quarter, Treasure Island Eastern Caves, Hrodmir Quara Scout Caves, Quara Grotto, Oramond.",
	},

	retarget = { every = 4, chance = 5 },
	prefers = { nearest = 100 },
	flees_below = 45,
	avoids = { "energy", "poison" },

	says = { "Tssss!", "Gaaahhh!", "Gluh! Gluh!", "Boohaa!" },

	loot = {
		{ "gold coin", chance = 87.62, count = 100 },
		{ "quara tentacle", chance = 14.62 },
		{ "longsword", chance = 6.91 },
		{ "shrimp", chance = 5.14, count = 3 },
		{ "brass armor", chance = 4.81 },
		{ "small amethyst", chance = 3.06 },
		{ "fish fin", chance = 0.49 },
	},

	resists = { energy = -10, earth = -10, fire = 100, ["life drain"] = 100, drown = 100, ice = 100 },
	immune = { "paralysis" },

	attacks = {
		{ "melee", damage = { 0, 135 }, effect = "blood" },
		{ element = "life drain", damage = { 0, 80 }, chance = 15, radius = 3, effect = "hit area" },
	},

	armor = 14, defense = 15, mitigation = 0.86,
})
