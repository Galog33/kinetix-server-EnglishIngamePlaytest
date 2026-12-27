monster("Memory of a Frazzlemaw", {
	health = 3770, experience = 1810, speed = 200,
	outfit = { look = 594 },
	corpse = 20233,

	loot = {
		{ "gold coin", count = 100 },
		{ "piece of iron", chance = 10.4 },
		{ "great health potion", chance = 15, count = 2 },
		{ "red crystal fragment", chance = 7.6 },
		{ "great mana potion", chance = 15, count = 3 },
		{ "brown crystal splinter", chance = 16 },
		{ "banana skin", chance = 9.5 },
		{ "ham", chance = 6, count = 2 },
		{ "violet crystal shard", chance = 3 },
		{ "gold ingot", chance = 2.3 },
		{ "fishbone", chance = 10 },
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

	armor = 30, defense = 30, mitigation = 1.4,
	defenses = {
		{ heals = { 250, 425 }, chance = 15, effect = "poison hit" },
	},
})
