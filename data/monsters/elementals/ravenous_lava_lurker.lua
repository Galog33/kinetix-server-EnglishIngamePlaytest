monster("Ravenous Lava Lurker", {
	health = 5000, experience = 4000, speed = 58,
	outfit = { look = 1041 },
	race = "fire",
	corpse = 11317,
	light = { level = 5, color = 192 },
	pushes_items = false,

	bestiary = {
		number = 1569, class = "elemental", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Gnome Deep Hub in the Gnomish area.",
	},

	retarget = { every = 5, chance = 8 },
	avoids = { "energy", "poison" },

	resists = { fire = 100 },
	absorbs = { fire = 100 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 215 } },
		{ "ravennouslavalurkerwave", damage = { 90, 120 }, chance = 25 },
		{ "ravennouslavalurkertarget", damage = { 82, 95 }, chance = 20 },
	},

	armor = 45, defense = 33, mitigation = 1.44,
})
