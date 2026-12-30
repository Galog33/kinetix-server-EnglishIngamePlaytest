monster("Crab", {
	health = 55, experience = 30, speed = 100,
	outfit = { look = 112 },
	race = "undead",
	corpse = 6039,
	mana = 305, summonable = true, convinceable = true, illusionable = true, pushable = true, pushes_items = false, pushes_creatures = false,

	bestiary = {
		number = 112, class = "aquatic", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Various locations like Goroma, Edron, Port Hope, Nargor and other Shattered Isles. There is also one located underwater by The Tibianic, however it is unreachable.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	avoids = { "fire", "energy" },

	loot = {
		{ "gold coin", chance = 80, count = 10 },
		{ 3578, chance = 20 }, -- fish
		{ "crab pincers", chance = 20 },
	},

	resists = { energy = -10, earth = 100, fire = -10, drown = 100, ice = 20 },

	attacks = {
		{ "melee", damage = { 0, 20 }, effect = "blood" },
	},

	armor = 28, defense = 10, mitigation = 1.22,
})
