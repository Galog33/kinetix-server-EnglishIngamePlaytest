monster("Pirate Corsair", {
	health = 675, experience = 350, speed = 119,
	outfit = { look = 98 },
	corpse = 18194,
	mana = 775, convinceable = true, illusionable = true, pushes_items = false,

	bestiary = {
		number = 250, class = "human", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Nargor, Trade Quarter, Foreigner Quarter Dock, Krailos Steppe During a World Change.",
	},

	retarget = { every = 4, chance = 15 },
	prefers = { nearest = 100 },
	flees_below = 40,
	avoids = { "fire", "energy", "poison" },

	says = { "Hiyaa!", "Give up!", "Plundeeeeer!" },

	loot = {
		{ "piggy bank", chance = 0.15 },
		{ "gold coin", chance = 50, count = 88 },
		{ "sabre", chance = 10 },
		{ "throwing star", chance = 8.4, count = 12 },
		{ "dark armor", chance = 1.65 },
		{ "dark shield", chance = 1 },
		{ "pirate boots", chance = 0.22 },
		{ "rum flask", chance = 0.13 },
		{ 5813, chance = 0.13 }, -- skull candle
		{ "pirate backpack", chance = 0.93 },
		{ "pirate hat", chance = 1.15 },
		{ "hook", chance = 0.6 },
		{ "eye patch", chance = 0.5 },
		{ "peg leg", chance = 0.6 },
		{ "strong health potion", chance = 0.82 },
		{ "compass", chance = 11.05 },
		{ "compass", chance = 11.02 },
	},

	resists = { earth = 20, fire = -10, ice = -5, holy = 10, death = -5 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 170 } },
		{ element = "physical", damage = { 0, 150 }, chance = 20, range = 3, missile = "throwing star" },
		{ "pirate corsair skill reducer", chance = 5 },
	},

	armor = 20, defense = 35, mitigation = 1.46,
})
