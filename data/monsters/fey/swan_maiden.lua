monster("Swan Maiden", {
	health = 800, experience = 700, speed = 117,
	outfit = { look = 138, legs = 114, feet = 78 },
	corpse = 25831,
	pushes_creatures = false,

	bestiary = {
		number = 1437, class = "fey", kills = { 50, 500, 1000 }, points = 25, stars = 3, occurrence = "uncommon",
		places = "Feyrist Meadows",
	},

	distance = 4, flees_below = 20,
	avoids = { "fire", "energy", "poison" },

	says = {
		"Nightmarish monster! This dream is not meant for you!",
		"You won't steal my robe! Back off!",
		"You are not allowed to lay eyes on me in this shape!",
		"Are you stalking me? You will bitterly regret this!",
	},

	loot = {
		{ "gold coin", chance = 30, count = 112 },
		{ "small enchanted emerald", chance = 0.492, count = 2 },
		{ "green mushroom", chance = 0.492, count = 2 },
		{ "white pearl", chance = 0.492, count = 2 },
		{ "opal", chance = 0.492, count = 2 },
		{ "strong mana potion", chance = 6.8 },
		{ "clerical mace", chance = 5.155 },
		{ "great mana potion", chance = 0.591 },
		{ "colourful snail shell", chance = 5.8 },
		{ "diamond sceptre", chance = 3.4 },
		{ "coral brooch", chance = 3.4 },
		{ "flower wreath", chance = 3.4 },
		{ "powder herb", chance = 3.4 },
		{ "silver brooch", chance = 3.4 },
		{ "summer dress", chance = 3.4 },
		{ "wild flowers", chance = 3.4 },
		{ "boots of haste", chance = 0.05 },
		{ "butterfly ring", chance = 0.1 },
	},

	resists = { physical = -10, earth = 30, fire = -10, holy = 30, death = 50 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 215 } },
		{ element = "energy", damage = { 60, 115 }, chance = 15, range = 7, effect = "energy hit", missile = "energy" },
		{ element = "mana drain", damage = { 82, 215 }, chance = 11, range = 7, effect = "holy area", missile = "holy" },
		{ slows = { by = 0.45, lasts = 5 }, chance = 11, radius = 6, effect = "pixie explosion" },
	},

	armor = 54, defense = 54, mitigation = 1.18,
	defenses = {
		{ heals = { 85, 105 }, chance = 15, effect = "blue magic" },
	},
})
