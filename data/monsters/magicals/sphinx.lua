monster("Sphinx", {
	health = 8500, experience = 6980, speed = 145,
	outfit = { look = 1188, body = 39, feet = 3, addons = 1 },
	corpse = 31386,

	bestiary = {
		number = 1808, class = "magical", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Nykri Delta, Kilmaresh Central Steppe, Kilmaresh Southern Steppe, Kilmaresh Catacombs.",
	},

	prefers = { nearest = 100 },
	flees_below = 10,
	side = "anuma", fights = { "player", "fafnar" },

	says = { "Don't disturb the holiness of this sacred site!", "Mortals are not tolerated here!", "No riddles. No puzzles. We are way beyond that!" },

	loot = {
		{ "platinum coin", count = 3 },
		{ "sphinx feather", chance = 7.22 },
		{ "magma amulet", chance = 7 },
		{ 31438, chance = 5.5 }, -- sphinx tiara
		{ "green gem", chance = 5.47 },
		{ "blue gem", chance = 4.32 },
		{ "magma boots", chance = 3.6 },
		{ "white pearl", chance = 3.3 },
		{ "lightning headband", chance = 3.1 },
		{ "lightning pendant", chance = 2.39 },
		{ "wand of starstorm", chance = 2 },
		{ "magma monocle", chance = 1.95 },
		{ "wand of defiance", chance = 1.8 },
		{ "magma legs", chance = 1.3 },
	},

	resists = { fire = 10, ice = -15, holy = 15, death = -12 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 400 } },
		{ element = "fire", damage = { 200, 500 }, chance = 30, length = 6, effect = "fire area" },
		{ element = "holy", damage = { 100, 350 }, chance = 35, range = 5, radius = 3, effect = "holy area", missile = "small holy", aim = "target" },
		{ element = "energy", damage = { 200, 400 }, chance = 25, radius = 3, effect = "energy area" },
	},

	armor = 82, defense = 82, mitigation = 3.92,
})
