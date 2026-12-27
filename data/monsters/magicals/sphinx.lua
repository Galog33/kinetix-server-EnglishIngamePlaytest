monster("Sphinx", {
	health = 8500, experience = 7500, speed = 145,
	outfit = { look = 1188, body = 39, feet = 3, addons = 1 },
	corpse = 31386,

	bestiary = {
		number = 1808, class = "magical", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Nykri Delta, Kilmaresh Central Steppe, Kilmaresh Southern Steppe, Kilmaresh Catacombs.",
	},

	prefers = { nearest = 100 },
	flees_below = 10,
	side = "anuma", fights = { "player", "fafnar" },

	loot = {
		{ "platinum coin", count = 3 },
		{ "sphinx feather", chance = 9.3 },
		{ "magma amulet", chance = 7 },
		{ 31438, chance = 5.5 }, -- sphinx tiara
		{ "magma boots", chance = 3.6 },
		{ "lightning pendant", chance = 3.5 },
		{ "lightning headband", chance = 3.1 },
		{ "wand of starstorm", chance = 2.9 },
		{ "wand of defiance", chance = 1.8 },
		{ "magma monocle", chance = 1.4 },
		{ "magma legs", chance = 1.3 },
	},

	resists = { fire = 10, ice = -15, holy = 15, death = -20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 400 } },
		{ element = "fire", damage = { 200, 500 }, chance = 30, length = 6, effect = "fire area" },
		{ element = "holy", damage = { 100, 350 }, chance = 35, range = 5, radius = 3, effect = "holy area", missile = "small holy", aim = "target" },
		{ element = "energy", damage = { 200, 400 }, chance = 25, radius = 3, effect = "energy area" },
	},

	armor = 82, defense = 82,
})
