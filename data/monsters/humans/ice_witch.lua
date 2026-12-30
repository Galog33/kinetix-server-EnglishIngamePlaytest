monster("Ice Witch", {
	health = 650, experience = 580, speed = 114,
	outfit = { look = 149, body = 9, legs = 86, feet = 86 },
	corpse = 18142,
	pushes_creatures = false,

	bestiary = {
		number = 331, class = "human", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Ice Witch Temple, tower in Krimhorn, caves around Hrodmir ('camps' area), Formorgar Glacier deepest mines, Magician Quarter in Yalahar (Level 60 Requirement Door).",
	},

	prefers = { nearest = 100 },
	distance = 4, steady = 70,
	avoids = { "fire", "energy", "poison" },

	says = { "So you think you are cool?", "I hope it is not too cold for you! HeHeHe.", "Freeze!" },

	loot = {
		{ "gold coin", chance = 29.63, count = 90 },
		{ "clerical mace", chance = 0.92 },
		{ "mystic turban", chance = 0.43 },
		{ "green mushroom", chance = 1.31 },
		{ "shard", chance = 0.53 },
		{ "diamond sceptre", chance = 0.33 },
		{ 7441, chance = 10 }, -- ice cube
		{ "crystal sword", chance = 0.4 },
		{ "pair of earmuffs", chance = 0.09 },
		{ "strong mana potion", chance = 0.82 },
		{ "glacier shoes", chance = 0.28 },
	},

	resists = { energy = -10, earth = 40, fire = 50, ice = 100, holy = 30, death = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 60 } },
		{ becomes = { item = 7172, lasts = 4 }, chance = 1, range = 7, effect = "blue magic", missile = "snowball" },
		{ element = "ice", damage = { 60, 130 }, chance = 10, length = 5, spread = 2, effect = "ice tornado" },
		{ element = "ice", damage = { 55, 115 }, chance = 20, range = 7, effect = "ice attack", missile = "small ice" },
		{ slows = { by = 0.6, lasts = 20 }, chance = 15, range = 7, effect = "ice tornado", missile = "small ice" },
	},

	armor = 70, defense = 20, mitigation = 1.44,
	defenses = {
		{ heals = { 90, 120 }, chance = 25, effect = "blue magic" },
	},
})
