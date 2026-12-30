monster("Lacewing Moth", {
	health = 900, experience = 800, speed = 190,
	outfit = { look = 1148 },
	corpse = 30175,
	light = { level = 5, color = 35 },
	prey = false,

	bestiary = {
		number = 1736, class = "vermin", kills = { 50, 500, 1000 }, points = 25, stars = 3, occurrence = "uncommon",
		places = "Court of Summer at day.",
	},

	resists = { ice = 30 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 5 } },
	},

	armor = 42, mitigation = 1.65,
})
