monster("Ogre Sage", {
	health = 4800, experience = 5500, speed = 230,
	outfit = { look = 1214 },
	corpse = 31535,

	bestiary = {
		number = 1822, class = "giant", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Kilmaresh Central Steppe, Kilmaresh Southern Steppe, Green Belt, Kilmaresh Mountains underground.",
	},

	prefers = { nearest = 70, most_harmful = 30 },
	distance = 4, steady = 70,
	side = "anuma", fights = { "player", "fafnar" },

	loot = {
		{ "platinum coin", count = 3 },
		{ "ogre ear stud", chance = 7.95 },
		{ "ogre nose ring", chance = 15.83 },
		{ "shamanic talisman", chance = 10.23 },
		{ "broken shamanic staff", chance = 12.5 },
		{ "skull fetish", chance = 9.09 },
		{ "terra boots", chance = 4.55 },
		{ "bone fetish", chance = 2.27 },
		{ "sacred tree amulet", chance = 1.14 },
	},

	resists = { energy = -30, earth = 25, holy = -10, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 450 } },
		{ element = "life drain", damage = { 50, 130 }, chance = 24, range = 7, missile = "small stone" },
		{ element = "energy", damage = { 100, 165 }, chance = 16, range = 4, effect = "poison area", missile = "small earth" },
		{ element = "death", damage = { 115, 200 }, chance = 10, range = 7, radius = 3, effect = "death area", missile = "death", aim = "target" },
		{ element = "earth", damage = { 200, 300 }, chance = 13, range = 7, radius = 4, effect = "poison hit", missile = "small earth", aim = "target" },
	},

	armor = 93, defense = 93, mitigation = 2.51,
	defenses = {
		{ hastens = { by = 0.3, lasts = 5 }, chance = 15, effect = "red magic" },
	},

	summons = {
		most = 1,
		{ "Young Goanna", chance = 10 },
	},
})
