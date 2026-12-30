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

	says = { "Burrn, burrn, burrn!", "Hooaara!", "Annihilation to all intruders!" },

	loot = {
		{ "platinum coin", count = 6 },
		{ "flaming arrow", chance = 22.04, count = 9 },
		{ "ogre ear stud", chance = 21.5 },
		{ "ogre nose ring", chance = 20.97 },
		{ "skull fetish", chance = 10.1 },
		{ "wand of inferno", chance = 7.52 },
		{ "small emerald", chance = 5.7 },
		{ "wand of draconia", chance = 5.1 },
		{ "violet crystal shard", chance = 4.28 },
		{ "prismatic quartz", chance = 3.99 },
		{ "jalapeno pepper", chance = 3.76, count = 3 },
		{ "blue crystal shard", chance = 3.43 },
		{ "onyx chip", chance = 2.27 },
		{ "blue gem", chance = 1.82 },
		{ "opal", chance = 1.79 },
		{ "wand of everblazing", chance = 1.08 },
		{ 282, chance = 0.931 }, -- giant shimmering pearl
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

	armor = 98, defense = 98, mitigation = 4.2,
})
