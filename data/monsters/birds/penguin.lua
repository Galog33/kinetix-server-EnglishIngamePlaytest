monster("Penguin", {
	health = 33, experience = 1, speed = 58,
	outfit = { look = 250 },
	corpse = 7334,
	pushes_items = false, pushable = true, mana = 290, summonable = true, convinceable = true, illusionable = true, pushes_creatures = false, prey = false,

	bestiary = {
		number = 318, class = "bird", kills = { 10, 100, 250 }, points = 5, stars = 1,
		places = "In and north of Formorgar Glacier, Nibelor, Helheim, Grimlund, south of Svargrond, Chyllfroest.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 32,
	avoids = { "fire", "energy", "poison" },

	loot = {
		{ 3578, chance = 7.83, count = 2 }, -- fish
		{ "rainbow trout", chance = 0.07 },
		{ "green perch", chance = 0.13 },
	},

	resists = { energy = -10, ice = 20 },

	attacks = {
		{ "melee", damage = { 0, 3 } },
	},

	armor = 2, defense = 5, mitigation = 0.12,
})
