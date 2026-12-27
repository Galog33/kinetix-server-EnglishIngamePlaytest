monster("Starving Wolf", {
	health = 85, experience = 65, speed = 94,
	outfit = { look = 27 },
	corpse = 5968,
	illusionable = true, pushable = true, pushes_items = false, pushes_creatures = false, prey = false,

	bestiary = {
		number = 723, class = "mammal", kills = { 25, 250, 500 }, points = 15, stars = 2, occurrence = "rare",
		places = "East, west and south-west of the Femor Hills.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 8,

	says = { "Gaarrrrrr", "Gnoorrr", "Yoooohhuuuu!" },

	loot = {
		{ "dirty fur", chance = 64.73 },
		{ "meat", chance = 5.3, count = 2 },
		{ "wolf paw", chance = 1.43 },
	},

	resists = { ice = -10, holy = 30, death = -5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 25 } },
	},

	armor = 2, defense = 10, mitigation = 0.33,
	defenses = {
		{ chance = 10, radius = 1, effect = "yellow rings" },
	},
})
