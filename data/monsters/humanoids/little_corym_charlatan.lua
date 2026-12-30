monster("Little Corym Charlatan", {
	health = 90, experience = 40, speed = 85,
	outfit = { look = 532, body = 79, legs = 80 },
	corpse = 17449,
	illusionable = true, prey = false,

	bestiary = {
		number = 920, class = "humanoid", kills = { 25, 250, 500 }, points = 15, stars = 2, occurrence = "uncommon",
		places = "Venore marshes.",
	},

	retarget = false,
	avoids = { "fire", "energy", "poison" },

	immune = { "paralysis" },

	attacks = {
		{ "melee", damage = { 0, 10 } },
	},

	armor = 3, defense = 10, mitigation = 0.35,
})
