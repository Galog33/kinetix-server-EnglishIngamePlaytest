monster("Mutated Rat", {
	health = 550, experience = 450, speed = 115,
	outfit = { look = 305 },
	corpse = 8957,

	bestiary = {
		number = 502, class = "mammal", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Alchemist Quarter, Arena and Zoo Quarter (Inside the arena with other mutated creatures), Razzachai, Vampire Castle on Vengoth, Robson's Isle, Mushroom Gardens, Souleater Mountains, Northern Zao Plantations, Middle Spike.",
	},

	prefers = { nearest = 100 },
	avoids = { "fire", "energy" },

	says = { "Grrrrrrrrrrrrrr!", "Fcccccchhhhhh" },

	loot = {
		{ "gold coin", chance = 78.5, count = 130 },
		{ 3049, chance = 0.54 }, -- stealth ring
		{ 3114, chance = 20.24 }, -- skull
		{ "mouldy cheese", chance = 0.95 },
		{ "halberd", chance = 2.99 },
		{ "plate shield", chance = 3.75 },
		{ "tower shield", chance = 0.05 },
		{ "green mushroom", chance = 1.39 },
		{ "stone herb", chance = 4.92 },
		{ "health potion", chance = 0.56 },
		{ "spellbook of enlightenment", chance = 0.3 },
		{ "mutated rat tail", chance = 3.8 },
	},

	resists = { earth = 100, fire = -10, ["life drain"] = 100, drown = 100, holy = 10, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 158 }, over_time = { condition = "poison", total = 100, every = 4 } },
		{ element = "earth", damage = { 45, 85 }, chance = 15, range = 7, effect = "poison area", missile = "poison" },
		-- poison
		{ over_time = { condition = "poison", total = { 80, 100 }, every = 2 }, chance = 10, length = 5, spread = 3, effect = "poison area" },
		{ slows = { by = 0.6, lasts = 30 }, chance = 10, range = 7, effect = "red magic" },
		{ element = "life drain", damage = { 30, 70 }, chance = 10, range = 7, radius = 3, effect = "red magic" },
		-- poison
		{ chance = 10, range = 7, radius = 3, effect = "poison area" }, -- it only shows; the file of Canary has a condition without damage
	},

	armor = 32, defense = 15, mitigation = 0.99,
	defenses = {
		{ heals = { 80, 95 }, chance = 5, effect = "blue magic" },
	},
})
