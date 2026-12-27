monster("Gloom Wolf", {
	health = 200, experience = 70, speed = 125,
	outfit = { look = 716 },
	corpse = 21983,
	illusionable = true, pushes_creatures = false,

	bestiary = {
		number = 1139, class = "mammal", kills = { 25, 250, 500 }, points = 15, stars = 2, occurrence = "uncommon",
		places = "Tainted Caves, Poacher Caves/Gloomy.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 8,
	avoids = { "fire", "energy", "poison" },

	loot = {
		{ "ham", chance = 20.12 },
		{ 3012, chance = 2 }, -- wolf tooth chain
		{ "gold coin", chance = 65, count = 48 },
		{ "meat", chance = 55, count = 2 },
		{ "wolf paw", chance = 0.98 },
		{ 22007, chance = 8 }, --gloom wolf fur
	},

	resists = { earth = 20, fire = -5, ice = -5, holy = -5, death = 10 },

	attacks = {
		{ "melee", damage = { 0, 92 } },
	},

	armor = 10, defense = 5, mitigation = 0.51,
})
