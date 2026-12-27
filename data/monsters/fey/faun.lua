monster("Faun", {
	health = 900, experience = 800, speed = 105,
	outfit = { look = 980, head = 61, body = 96, legs = 95, feet = 62 },
	corpse = 25815,
	pushes_creatures = false,

	bestiary = {
		number = 1434, class = "fey", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Feyrist (daytime).",
	},

	flees_below = 20,
	avoids = { "fire", "energy", "poison" },

	says = { "In vino veritas! Hahaha!", "Wine, women and song!", "Are you posing a threat to this realm? I suppose so." },

	loot = {
		{ "gold coin", chance = 30, count = 136 },
		{ "goat grass", chance = 5.155 },
		{ "leaf star", chance = 10, count = 7 },
		{ "grapes", chance = 30.1, count = 2 },
		{ "small enchanted sapphire", chance = 0.492, count = 2 },
		{ "leaf legs", chance = 0.492 },
		{ "dandelion seeds", chance = 5.8 },
		{ "shimmering beetles", chance = 0.492 },
		{ "panpipes", chance = 0.172 },
		{ "cookie", chance = 55, count = 5 },
		{ "great health potion", chance = 6.4, count = 2 },
		{ "wooden spellbook", chance = 0.092 },
		{ "strong health potion", chance = 6.8, count = 2 },
		{ "fresh fruit", chance = 3.4, count = 3 },
		{ "rainbow quartz", chance = 1.086, count = 4 },
		{ "small stone", chance = 0.492, count = 3 },
		{ "wood cape", chance = 0.492 },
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

	armor = 45, defense = 45, mitigation = 1.1,
	defenses = {
		{ heals = { 75, 90 }, chance = 15, effect = "blue magic" },
	},
})
