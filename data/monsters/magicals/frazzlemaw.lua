monster("Frazzlemaw", {
	health = 4100, experience = 3740, speed = 200,
	outfit = { look = 594 },
	corpse = 20233,

	bestiary = {
		number = 1022, class = "magical", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Lower Roshamuul, Guzzlemaw Valley, the entrance to Upper Roshamuul.",
	},

	says = {
		"Mwaaahgod! Overmwaaaaah! *gurgle*",
		"Mwaaaahnducate youuuuuu *gurgle*, mwaaah!",
		"Mmmwhamwhamwhah, mwaaah!",
	},
	shouts = { "MMMWAHMWAHMWAHMWAAAAH!" },

	loot = {
		{ "gold coin", count = 100 },
		{ "platinum coin", count = 7 },
		{ "frazzle tongue", chance = 18.76 },
		{ "brown crystal splinter", chance = 16 },
		{ "frazzle skin", chance = 16 },
		{ "great mana potion", chance = 15, count = 3 },
		{ "great health potion", chance = 15, count = 2 },
		{ 3114, chance = 12.68 }, -- skull
		{ 5951, chance = 10.8 }, -- fish tail
		{ "piece of iron", chance = 10.4 },
		{ "remains of a fish", chance = 10.1 },
		{ "fishbone", chance = 10 },
		{ 3115, chance = 10 }, -- bone
		{ 16279, chance = 10 }, -- crystal rubbish
		{ "banana skin", chance = 9.5 },
		{ 3578, chance = 6.75, count = 3 }, -- fish
		{ "ham", chance = 6, count = 2 },
		{ 3116, chance = 5.5 }, -- big bone
		{ "hardened bone", chance = 5 },
		{ "red crystal fragment", chance = 4.91 },
		{ "fish fin", chance = 4.7 },
		{ "two handed sword", chance = 3.2 },
		{ "iron ore", chance = 3 },
		{ "violet crystal shard", chance = 3 },
		{ "gold ingot", chance = 2.3 },
		{ "haunted blade", chance = 2.24 },
		{ "assassin dagger", chance = 1 },
		{ "nightmare blade", chance = 0.771 },
		{ "cluster of solace", chance = 0.499 },
		{ "traditional sai", chance = 0.119 },
	},

	resists = { physical = 5, energy = 15, earth = 20, fire = 10, ice = 5, holy = -5, death = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 400 } },
		-- bleed
		{ over_time = { condition = "bleeding", total = { 300, 400 }, every = 2 }, chance = 10, radius = 3, effect = "blood" },
		{ element = "life drain", damage = { 0, 700 }, chance = 10, length = 5, effect = "explosion" },
		{ element = "physical", damage = { 0, 400 }, chance = 15, radius = 2, effect = "stones", missile = "large rock", aim = "target" },
		{ slows = { by = 0.6, lasts = 15 }, chance = 15, radius = 5, effect = "red magic" },
		{ element = "mana drain", damage = { 80, 150 }, chance = 10, radius = 4, effect = "red magic" },
	},

	armor = 74, defense = 30, mitigation = 3.68,
	defenses = {
		{ heals = { 250, 425 }, chance = 15, effect = "poison hit" },
	},
})
