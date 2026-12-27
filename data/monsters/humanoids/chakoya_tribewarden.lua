monster("Chakoya Tribewarden", {
	health = 68, experience = 40, speed = 62,
	outfit = { look = 249 },
	corpse = 7320,
	mana = 305, convinceable = true, pushes_items = false, pushes_creatures = false,

	bestiary = {
		number = 319, class = "humanoid", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Inukaya, Chyllfroest, Chakoya Iceberg, Nibelor (during a quest).",
	},

	retarget = false,
	prefers = { nearest = 100 },
	steady = 80,
	avoids = { "fire", "energy", "poison" },

	says = { "Quisavu tukavi!", "Si siyoqua jamjam!", "Achuq! jinuma!", "Si ji jusipa!" },

	loot = {
		{ "gold coin", chance = 79.59, count = 20 },
		{ "short sword", chance = 4.81 },
		{ "bone shield", chance = 1.03 },
		{ 3578, chance = 19.37 }, -- fish
		{ "northern pike", chance = 0.06 },
		{ "rainbow trout", chance = 0.05 },
		{ "green perch", chance = 0.1 },
		{ "mammoth whopper", chance = 0.13 },
		{ "fireproof horn", chance = 0.35 },
	},

	resists = { energy = -15, fire = 25, ice = 100, holy = 10, death = -5 },

	attacks = {
		{ "melee", damage = { 0, 30 } },
	},

	armor = 9, defense = 10, mitigation = 0.33,
})
