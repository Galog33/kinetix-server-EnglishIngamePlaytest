monster("Ogre Ruffian", {
	health = 5500, experience = 5000, speed = 215,
	outfit = { look = 1212 },
	corpse = 31527,

	bestiary = {
		number = 1820, class = "giant", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Kilmaresh Central Steppe, Kilmaresh Southern Steppe, Green Belt, Kilmaresh Mountains underground.",
	},

	prefers = { nearest = 70, most_harmful = 30 },
	steady = 70,
	side = "anuma", fights = { "player", "fafnar" },

	loot = {
		{ "platinum coin", count = 5 },
		{ "ogre ear stud", chance = 17.27 },
		{ "ogre nose ring", chance = 15.83 },
		{ "pair of iron fists", chance = 2.16 },
		{ "meat", chance = 8.63, count = 5 },
		{ "diamond sceptre", chance = 5.76 },
		{ "war hammer", chance = 2.16 },
		{ "metal spats", chance = 1.44 },
		{ "skull fetish", chance = 1.44 },
		{ "stone skin amulet", chance = 4.32 },
	},

	resists = { physical = 50, ice = -20 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 450 } },
		{ element = "physical", damage = { 250, 450 }, chance = 13, radius = 5, effect = "groundshaker" },
		{ element = "physical", damage = { 200, 350 }, chance = 15, range = 4, radius = 5, effect = "poff", missile = "large rock", aim = "target" },
	},

	armor = 102, defense = 102, mitigation = 2.72,
})
