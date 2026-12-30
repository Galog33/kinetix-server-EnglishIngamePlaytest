monster("Swan Maiden", {
	health = 800, experience = 700, speed = 117,
	outfit = { look = 138, legs = 114, feet = 78 },
	corpse = 25831,
	pushes_creatures = false,

	bestiary = {
		number = 1437, class = "fey", kills = { 50, 500, 1000 }, points = 25, stars = 3, occurrence = "uncommon",
		places = "Feyrist Meadows",
	},

	distance = 4, flees_below = 40,
	avoids = { "fire", "energy", "poison" },

	says = {
		"Nightmarish monster! This dream is not meant for you!",
		"You won't steal my robe! Back off!",
		"You are not allowed to lay eyes on me in this shape!",
		"Are you stalking me? You will bitterly regret this!",
	},

	loot = {
		{ "gold coin", chance = 60, count = 150 },
		{ "wild flowers", chance = 20 },
		{ "colourful snail shell", chance = 14.7 },
		{ "powder herb", chance = 5.33 },
		{ "silver brooch", chance = 3.4 },
		{ "great mana potion", chance = 3.16 },
		{ "small enchanted emerald", chance = 2.62, count = 2 },
		{ "white pearl", chance = 2.03, count = 2 },
		{ "coral brooch", chance = 1.92 },
		{ "opal", chance = 1.87, count = 2 },
		{ "green mushroom", chance = 1.37 },
		{ "clerical mace", chance = 0.966 },
		{ "boots of haste", chance = 0.848 },
		{ "strong mana potion", chance = 0.817 },
		{ "butterfly ring", chance = 0.738 },
		{ "summer dress", chance = 0.463 },
		{ "flower wreath", chance = 0.416 },
		{ "diamond sceptre", chance = 0.369 },
	},

	resists = { physical = -10, earth = 30, fire = -10, holy = 30, death = 50 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 215 } },
		{ element = "energy", damage = { 60, 115 }, chance = 15, range = 7, effect = "energy hit", missile = "energy" },
		{ element = "mana drain", damage = { 82, 215 }, chance = 11, range = 7, effect = "holy area", missile = "holy" },
		{ slows = { by = 0.45, lasts = 5 }, chance = 11, radius = 6, effect = "pixie explosion" },
	},

	armor = 54, defense = 54, mitigation = 1.87,
	defenses = {
		{ heals = { 85, 105 }, chance = 15, effect = "blue magic" },
	},
})
