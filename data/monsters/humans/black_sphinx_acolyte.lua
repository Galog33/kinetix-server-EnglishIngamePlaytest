monster("Black Sphinx Acolyte", {
	health = 8100, experience = 7200, speed = 155,
	outfit = { look = 1200, head = 95, body = 95, legs = 94, feet = 95 },
	corpse = 31423,
	pushes_creatures = false,

	bestiary = {
		number = 1800, class = "human", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Issavi Sewers, Kilmaresh Catacombs and Kilmaresh Mountains (above and under ground).",
	},

	prefers = { nearest = 100 },
	steady = 70,
	side = "fafnar", fights = { "player", "anuma" },

	says = { "Darkness is the mother of all knowledge!", "Get thee gone, unworthy!", "The Black Sphinx will prevail!" },

	loot = {
		{ "platinum coin", count = 5 },
		{ "snakebite rod", chance = 7.27 },
		{ "blue crystal shard", chance = 6.62 },
		{ "underworld rod", chance = 6.33 },
		{ 31331, chance = 3.4 }, -- empty honey glass
		{ "opal", chance = 3.2, count = 2 },
		{ "violet gem", chance = 2.6 },
		{ "small enchanted emerald", chance = 2.58, count = 3 },
		{ "wand of voodoo", chance = 2.2 },
	},

	resists = { earth = 10, holy = -30, death = 100 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 400 } },
		{ element = "earth", damage = { 300, 400 }, chance = 10, radius = 3, effect = "small plants" },
		{ element = "death", damage = { 400, 450 }, chance = 13, range = 4, radius = 3, effect = "death area", missile = "sudden death", aim = "target" },
	},

	armor = 82, defense = 82, mitigation = 3.64,

	summons = {
		most = 1,
		{ "Skeleton Elite Warrior", chance = 10 },
	},
})
