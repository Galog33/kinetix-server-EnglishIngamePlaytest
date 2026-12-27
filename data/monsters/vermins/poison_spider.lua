monster("Poison Spider", {
	health = 26, experience = 22, speed = 80,
	outfit = { look = 36 },
	race = "venom",
	corpse = 5974,
	mana = 270, summonable = true, illusionable = true, pushable = true, pushes_items = false, pushes_creatures = false,

	bestiary = {
		number = 36, class = "vermin", kills = { 10, 100, 250 }, points = 5, stars = 1,
		places = "Found in various caves and plains around Tibia (including Rookgaard).",
	},

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 6,
	avoids = { "fire", "energy" },

	loot = {
		{ "gold coin", chance = 75, count = 4 },
		{ "poison spider shell", chance = 1.14 },
	},

	resists = { earth = 100, fire = -10 },

	attacks = {
		{ "melee", damage = { 0, 20 }, over_time = { condition = "poison", total = 30, every = 4 } },
	},

	armor = 2, defense = 5, mitigation = 0.15,
})
