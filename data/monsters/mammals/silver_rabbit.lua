monster("Silver Rabbit", {
	health = 15, experience = 0, speed = 92,
	outfit = { look = 262 },
	corpse = 7338,
	pushes_items = false, pushable = true, mana = 220, summonable = true, convinceable = true, illusionable = true, pushes_creatures = false, prey = false,

	bestiary = {
		number = 327, class = "mammal", kills = { 10, 100, 250 }, points = 5, stars = 1,
		places = "A lot of places on the Ice Islands and one on Rookgaard (unreachable).",
	},

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 15, steady = 70,
	avoids = { "fire", "energy", "poison" },

	loot = {
		{ "meat", chance = 86.17, count = 2 },
		{ 3595, chance = 11.15 }, -- carrot
		{ "silky fur", chance = 28.67 },
	},

	armor = 1, defense = 5, mitigation = 0.08,
})
