monster("Bug", {
	health = 29, experience = 18, speed = 80,
	outfit = { look = 45 },
	race = "venom",
	corpse = 5990,
	mana = 250, summonable = true, convinceable = true, illusionable = true, pushable = true, pushes_items = false, pushes_creatures = false,

	bestiary = {
		number = 45, class = "vermin", kills = { 10, 100, 250 }, points = 5, stars = 1,
		places = "In many parts around Tibia, including Rookgaard.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },

	loot = {
		{ "gold coin", chance = 51.17, count = 6 },
		{ "cherry", chance = 2.59, count = 3 },
	},

	resists = { fire = -10 },

	attacks = {
		{ "melee", damage = { 0, 23 } },
	},

	armor = 2, defense = 5, mitigation = 0.12,
})
