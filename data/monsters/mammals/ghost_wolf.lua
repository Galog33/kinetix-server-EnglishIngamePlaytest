monster("Ghost Wolf", {
	health = 160, experience = 65, speed = 135,
	outfit = { look = 730 },
	corpse = 22078,
	illusionable = true, pushes_creatures = false, prey = false,

	bestiary = {
		number = 1148, class = "undead", kills = { 25, 250, 500 }, points = 15, stars = 2, occurrence = "rare",
		places = "Poacher Caves/Gloomy.",
	},

	retarget = false,
	flees_below = 20,
	prefers = { nearest = 100 },
	steady = 80,
	avoids = { "fire", "energy", "poison" },

	loot = {
		{ "gold coin", chance = 65, count = 20 },
		{ "stone skin amulet", chance = 0.189 },
	},

	resists = { physical = 35, earth = 10, fire = -5, holy = -5, death = 20 },
	immune = { "paralysis", "outfit" },

	attacks = {
		{ "melee", damage = { 0, 50 } },
	},

	armor = 12, defense = 15, mitigation = 0.8,
})
