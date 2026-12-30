monster("Faun", {
	health = 900, experience = 800, speed = 105,
	outfit = { look = 980, head = 61, body = 96, legs = 95, feet = 62 },
	corpse = 25815,
	pushes_creatures = false,

	bestiary = {
		number = 1434, class = "fey", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Feyrist (daytime).",
	},

	flees_below = 60,
	avoids = { "fire", "energy", "poison" },

	says = { "In vino veritas! Hahaha!", "Wine, women and song!", "Are you posing a threat to this realm? I suppose so." },

	loot = {
		{ "gold coin", chance = 100, count = 219 },
		{ "dandelion seeds", chance = 15.2 },
		{ "strong health potion", chance = 12.2, count = 2 },
		{ "leaf star", chance = 10, count = 7 },
		{ "shimmering beetles", chance = 9.88 },
		{ "fresh fruit", chance = 9.81, count = 3 },
		{ "goat grass", chance = 7.96 },
		{ "cookie", chance = 6.13, count = 5 },
		{ "rainbow quartz", chance = 5.55, count = 3 },
		{ "panpipes", chance = 5.34 },
		{ "small stone", chance = 5.18, count = 5 },
		{ "grapes", chance = 5.08, count = 2 },
		{ "great health potion", chance = 3.29, count = 2 },
		{ "small enchanted sapphire", chance = 2.58, count = 2 },
		{ "wood cape", chance = 2.29 },
		{ "leaf legs", chance = 0.492 },
		{ "wooden spellbook", chance = 0.364 },
		{ 5792, chance = 0.08 }, -- die
		{ "mandrake", chance = 0.05 },
	},

	resists = { physical = 10, energy = -10, earth = 70, fire = -15, holy = 30, death = 20 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 370 } },
		{ element = "earth", damage = { 60, 115 }, chance = 15, range = 7, effect = "poison area", missile = "poison" },
		{ drunk = 25, chance = 11, length = 4, spread = 2, effect = "purple sound" },
		{ element = "physical", damage = { 0, 100 }, chance = 30, range = 7, missile = "leafstar" },
	},

	armor = 45, defense = 45, mitigation = 1.74,
	defenses = {
		{ heals = { 75, 90 }, chance = 15, effect = "blue magic" },
	},
})
