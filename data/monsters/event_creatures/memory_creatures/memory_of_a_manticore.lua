monster("Memory of a Manticore", {
	health = 3730, experience = 1590, speed = 150,
	outfit = { look = 1189, head = 116, body = 97, legs = 113, feet = 20 },
	corpse = 31390,

	prefers = { nearest = 100 },
	distance = 4,

	loot = {
		{ "gold coin", count = 63 },
		{ "green crystal fragment", chance = 7 },
		{ "small emerald", chance = 6.89, count = 2 },
		{ "flaming arrow", chance = 4.09, count = 3 },
		{ "rainbow quartz", chance = 3.37 },
		{ "violet gem", chance = 1.7 },
		{ "bottle of champagne", chance = 1.41 },
		{ "special fx box", chance = 1.3 },
		{ "royal star", chance = 0.761 },
		{ "prismatic quartz", chance = 0.719 },
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 100 } },
		{ element = "fire", damage = { 50, 150 }, chance = 13, length = 8, effect = "burning" },
		{ element = "earth", damage = { 50, 150 }, every = 4, chance = 15, radius = 3, effect = "green rings", missile = "envenomed arrow", aim = "target" },
		{ element = "fire", damage = { 10, 100 }, chance = 22, range = 4, missile = "burst arrow" },
	},

	armor = 78, defense = 78, mitigation = 1.91,
})
