monster("Memory of a Frazzlemaw", {
	health = 3770, experience = 1810, speed = 200,
	outfit = { look = 594 },
	corpse = 20233,

	loot = {
		{ "gold coin", count = 100 },
		{ "brown crystal splinter", chance = 16 },
		{ "great health potion", chance = 15, count = 2 },
		{ "great mana potion", chance = 15, count = 3 },
		{ "piece of iron", chance = 10.4 },
		{ "fishbone", chance = 10 },
		{ 3115, chance = 9.97 }, -- bone
		{ "banana skin", chance = 9.5 },
		{ 5951, chance = 7.92 }, -- fish tail
		{ "red crystal fragment", chance = 7.6 },
		{ "ham", chance = 6, count = 2 },
		{ 3578, chance = 5.87 }, -- fish
		{ "crystal rubbish", chance = 5.28 },
		{ "big bone", chance = 4.4 },
		{ "violet crystal shard", chance = 3 },
		{ "gold ingot", chance = 2.3 },
		{ "bottle of champagne", chance = 2.05 },
		{ "special fx box", chance = 0.293 },
		{ "cluster of solace", chance = 0.293 },
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 100 } },
		-- bleed
		{ over_time = { condition = "bleeding", total = { 50, 120 }, every = 2 }, chance = 10, radius = 3, effect = "blood" },
		{ element = "physical", damage = { 0, 110 }, chance = 10, length = 5, effect = "explosion" },
		{ element = "physical", damage = { 0, 100 }, chance = 15, radius = 2, effect = "stones", missile = "large rock", aim = "target" },
		{ slows = { by = 0.6, lasts = 15 }, chance = 15, radius = 5, effect = "red magic" },
		{ element = "mana drain", damage = { 80, 150 }, chance = 10, radius = 4, effect = "red magic" },
	},

	armor = 30, defense = 30, mitigation = 2.23,
	defenses = {
		{ heals = { 250, 425 }, chance = 15, effect = "poison hit" },
	},
})
