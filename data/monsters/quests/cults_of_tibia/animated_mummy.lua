monster("Animated Mummy", {
	health = 240, experience = 150, speed = 75,
	outfit = { look = 65 },
	race = "undead",
	corpse = 6004,
	pushes_creatures = false,

	loot = {
		{ 3007, chance = 1.5 }, -- crystal ring
		{ "silver brooch", chance = 4 },
		{ "black pearl", chance = 1 },
		{ "gold coin", chance = 38, count = 80 },
		{ "strange talisman", chance = 5 },
		{ 3046, chance = 5.8 }, -- magic light wand
		{ "silver amulet", chance = 0.1 },
		{ "poison dagger", chance = 0.45 },
		{ "black shield", chance = 0.17 },
		{ "worm", chance = 19, count = 3 },
		{ "yellow piece of cloth", chance = 0.9 },
		{ "gauze bandage", chance = 10 },
		{ "mini mummy", chance = 0.01 },
		{ "flask of embalming fluid", chance = 11.69 },
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 85 }, over_time = { condition = "poison", total = 4, every = 4 } },
		{ element = "death", damage = { 30, 40 }, chance = 20, range = 1, effect = "small clouds" },
		{ slows = { by = 0.226, lasts = 10 }, chance = 15, range = 7, effect = "red magic" },
	},

	armor = 15, defense = 15,
})
