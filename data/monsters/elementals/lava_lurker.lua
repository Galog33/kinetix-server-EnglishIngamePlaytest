monster("Lava Lurker", {
	health = 5900, experience = 4000, speed = 58,
	outfit = { look = 1041 },
	race = "fire",
	corpse = 27586,
	light = { level = 5, color = 192 },

	bestiary = {
		number = 1563, class = "elemental", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Gnome Deep Hub",
	},

	retarget = { every = 5, chance = 8 },
	avoids = { "energy", "poison" },

	says = { "wobble wobble", "hot hot hot!" },

	loot = {
		{ 676, chance = 14.62, count = 2 }, -- small enchanted ruby
		{ "might ring", chance = 0.0278 },
	},

	resists = { fire = 100 },
	absorbs = { fire = 100 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 200 } },
		{ element = "fire", damage = { 70, 300 }, every = 1, chance = 15, range = 7, length = 3, effect = "burning" },
		{ element = "fire", damage = { 0, 100 }, every = 1, chance = 12, range = 7, length = 6, effect = "burning" },
	},

	armor = 82, defense = 33, mitigation = 3.45,
})
