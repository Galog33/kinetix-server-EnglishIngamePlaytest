monster("Hibernal Moth", {
	health = 850, experience = 700, speed = 200,
	outfit = { look = 1149 },
	corpse = 30179,
	light = { level = 5, color = 197 },
	prey = false,

	bestiary = {
		number = 1737, class = "vermin", kills = { 50, 500, 1000 }, points = 25, stars = 3, occurrence = "uncommon",
		places = "Court of Winter at night.",
	},

	resists = { fire = -30, ice = 25 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 5 } },
	},

	armor = 37, defense = 5, mitigation = 1.87,
})
