monster("Ogre Rowdy", {
	health = 4500, experience = 4200, speed = 210,
	outfit = { look = 1213 },
	corpse = 31531,

	bestiary = {
		number = 1821, class = "giant", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Kilmaresh Central Steppe, Kilmaresh Southern Steppe, Green Belt, Kilmaresh Mountains underground.",
	},

	prefers = { nearest = 70, most_harmful = 30 },
	steady = 70,
	side = "anuma", fights = { "player", "fafnar" },

	loot = {
		{ "platinum coin", count = 6 },
		{ "flaming arrow", chance = 22.04, count = 19 },
		{ "ogre ear stud", chance = 12.9 },
		{ "ogre nose ring", chance = 20.97 },
		{ "skull fetish", chance = 12.9 },
		{ "wand of inferno", chance = 10 },
		{ "jalapeno pepper", chance = 3.76, count = 3 },
		{ "wand of draconia", chance = 2.15 },
		{ "wand of everblazing", chance = 1.08 },
		{ "ogre choppa", chance = 0.54 },
	},

	resists = { energy = -10, earth = 100, fire = 30, ice = -30 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 450 } },
		{ element = "fire", damage = { 250, 400 }, chance = 13, range = 5, radius = 4, effect = "explosion hit", missile = "whirling axe", aim = "target" },
		{ element = "fire", damage = { 200, 450 }, chance = 15, radius = 3, effect = "fire area" },
		{ element = "fire", damage = { 280, 420 }, chance = 18, range = 3, missile = "flaming arrow" },
	},

	armor = 98, defense = 98, mitigation = 2.63,
})
