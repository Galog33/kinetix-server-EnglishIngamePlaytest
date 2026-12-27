monster("Dark Faun", {
	health = 1100, experience = 900, speed = 108,
	outfit = { look = 980, head = 94, body = 95, feet = 94 },
	corpse = 25814,
	pushes_creatures = false,

	bestiary = {
		number = 1496, class = "fey", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Feyrist (nighttime) and its underground (all day).",
	},

	flees_below = 20,
	avoids = { "fire", "energy", "poison" },

	says = {
		"This will be your last dance!",
		"This is a nightmare and you won't wake up!",
		"Blood, fight and rage!",
		"You're a threat to this realm! You have to die!",
	},

	loot = {
		{ "gold coin", chance = 30, count = 112 },
		{ "wood cape", chance = 0.492 },
		{ "wooden spellbook", chance = 0.092 },
		{ "mandrake", chance = 0.05 },
		{ "leaf legs", chance = 0.492 },
		{ "small stone", chance = 0.492, count = 4 },
		{ "small enchanted sapphire", chance = 0.492, count = 2 },
		{ "shimmering beetles", chance = 0.492 },
		{ "cave turnip", chance = 55, count = 4 },
		{ "leaf legs", chance = 0.719 },
		{ "dark mushroom", chance = 0.719 },
		{ "panpipes", chance = 0.719 },
		{ "prismatic quartz", chance = 0.719 },
		{ "leaf star", chance = 10, count = 8 },
		{ "strong health potion", chance = 6.8, count = 2 },
		{ "goat grass", chance = 5.155 },
		{ "great health potion", chance = 0.591 },
	},

	resists = { physical = 10, energy = -10, earth = 70, fire = -5, holy = -10, death = 40 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 515 } },
		{ element = "earth", damage = { 60, 115 }, chance = 15, range = 7, effect = "poison area", missile = "poison" },
		{ drunk = 25, chance = 11, length = 4, spread = 2, effect = "purple sound" },
		{ element = "physical", damage = { 0, 100 }, chance = 30, range = 7, missile = "leafstar" },
	},

	armor = 50, defense = 50, mitigation = 1.21,
	defenses = {
		{ heals = { 85, 105 }, chance = 15, effect = "blue magic" },
	},
})
