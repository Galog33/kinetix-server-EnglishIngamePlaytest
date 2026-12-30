monster("Animated Guzzlemaw", {
	health = 6400, experience = 5500, speed = 135,
	outfit = { look = 584 },
	corpse = 20151,

	steady = 80,

	loot = {
		{ "gold coin", count = 100 },
		{ "platinum coin", count = 7 },
		{ "great health potion", chance = 18.5, count = 2 },
		{ "great mana potion", chance = 17, count = 3 },
		{ "frazzle tongue", chance = 15 },
		{ "frazzle skin", chance = 14 },
		{ "brown crystal splinter", chance = 12, count = 2 },
		{ 16279, chance = 12 }, -- crystal rubbish
		{ 5951, chance = 11 }, -- fish tail. ASSUMED(15.40): the chance
		{ "banana skin", chance = 10.7 },
		{ "piece of iron", chance = 10.5 },
		{ 3114, chance = 10.4 }, -- skull
		{ "remains of a fish", chance = 10.11 },
		{ "ham", chance = 10 },
		{ "fishbone", chance = 9.5 },
		{ 3115, chance = 9.2 }, -- bone
		{ "red crystal fragment", chance = 7.6 },
		{ 3578, chance = 7, count = 3 }, -- fish
		{ "hardened bone", chance = 5.7 },
		{ "fish fin", chance = 5 },
		{ "cluster of solace", chance = 4.92 },
		{ 3116, chance = 4.5 }, -- big bone
		{ "iron ore", chance = 3 },
		{ "violet crystal shard", chance = 3 },
		{ "two handed sword", chance = 2.7 },
		{ "haunted blade", chance = 2 },
		{ "traditional sai", chance = 1.2 },
		{ "assassin dagger", chance = 1 },
		{ "nightmare blade", chance = 0.38 },
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 499 } },
		-- bleed
		{ over_time = { condition = "bleeding", total = { 500, 1000 }, every = 2 }, chance = 10, radius = 3, effect = "blood" },
		{ element = "physical", damage = { 0, 900 }, chance = 10, length = 8, effect = "explosion" },
		{ element = "physical", damage = { 0, 500 }, chance = 20, radius = 2, effect = "stones", missile = "large rock", aim = "target" },
		{ slows = { by = 0.8, lasts = 15 }, chance = 15, radius = 6, effect = "red magic" },
		{ element = "life drain", damage = { 0, 800 }, chance = 10, length = 8, effect = "red magic" },
	},

	armor = 50, defense = 50,
	defenses = {
		{ heals = { 250, 425 }, chance = 20, effect = "poison hit" },
	},
})
