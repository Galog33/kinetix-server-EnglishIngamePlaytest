monster("Dark Faun", {
	health = 1100, experience = 900, speed = 108,
	outfit = { look = 980, head = 94, body = 95, feet = 94 },
	corpse = 25814,
	pushes_creatures = false,

	bestiary = {
		number = 1496, class = "fey", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Feyrist (nighttime) and its underground (all day).",
	},

	avoids = { "fire", "energy", "poison" },

	says = {
		"This will be your last dance!",
		"This is a nightmare and you won't wake up!",
		"Blood, fight and rage!",
		"You're a threat to this realm! You have to die!",
	},

	loot = {
		{ "gold coin", chance = 100, count = 201 },
		{ "fairy wings", chance = 14.1 },
		{ "strong health potion", chance = 12, count = 2 },
		{ "shimmering beetles", chance = 10 },
		{ "goat grass", chance = 8.72 },
		{ "leaf star", chance = 6.79, count = 8 },
		{ "cave turnip", chance = 6.1, count = 2 },
		{ "prismatic quartz", chance = 5.57 },
		{ "dark mushroom", chance = 5.18, count = 2 },
		{ "small stone", chance = 4.43, count = 4 },
		{ "great health potion", chance = 3.61, count = 2 },
		{ "panpipes", chance = 2.72 },
		{ "small enchanted sapphire", chance = 2.35, count = 2 },
		{ "wood cape", chance = 1.7 },
		{ "leaf legs", chance = 0.719 },
		{ "leaf legs", chance = 0.492 },
		{ 5792, chance = 0.0973 }, -- die
		{ "wooden spellbook", chance = 0.092 },
		{ "mandrake", chance = 0.05 },
	},

	resists = { physical = 10, energy = -10, earth = 70, fire = -5, holy = -10, death = 40 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 515 } },
		{ element = "earth", damage = { 60, 115 }, chance = 15, range = 7, effect = "poison area", missile = "poison" },
		{ drunk = 25, chance = 11, length = 4, spread = 2, effect = "purple sound" },
		{ element = "physical", damage = { 0, 100 }, chance = 30, range = 7, missile = "leafstar" },
	},

	armor = 50, defense = 50, mitigation = 1.91,
	defenses = {
		{ heals = { 85, 105 }, chance = 15, effect = "blue magic" },
	},
})
